<div align="center">

<img src="assets/logo.svg" alt="ARA 361 — cianotipo da braquistócrona" width="220">

# ARA 361 — Cálculo das Variações em Forth

*"O caminho de menor ação"*

<img src="assets/demo.gif" alt="ARA 361 em ação: demonstração no terminal" width="820">

</div>

Agente matemático especializado da família **ARA** (de allyxzs), escrito em
**Forth** (gforth). Entre todos os caminhos possíveis, a natureza escolhe um
extremo: a luz, o de menor tempo; o cabo suspenso, o de menor energia; o
filme de sabão, o de menor área. O ARA 361 calcula esses extremos de
verdade — integração numérica, bisseção e funcionais avaliados na pilha de
floats do gforth — e apresenta tudo como uma folha de desenho técnico:
cianotipo azul, linhas brancas, cotas e carimbo **REV. A**.

<img src="assets/print.png" alt="Saída da demonstração do ARA 361" width="820">

## O que ele calcula

| Problema | Resultado | Conferência |
|---|---|---|
| Braquistócrona de (0,0) a (2,−1) | cicloide **0,805564 s** | arco 0,830314 s · reta 1,009638 s |
| Braquistócrona de (0,0) a (1,−1) | cicloide **0,582895 s** | arco 0,591960 s · reta 0,638551 s |
| Catenária, vão 2 m, cabo 2,5 m | a = 0,845505 m, flecha **0,663594 m** | comprimento por integral = 2,500000 m |
| Catenoide, anéis R=1, distância 1 | área do filme **5,991797** | dois discos (Goldschmidt): 6,283185 |
| Isoperimétrico, polígono de 64 lados | 4πA/L² = **0,999197** | limite do círculo = 1 |
| Euler-Lagrange ∫(y′²+y²), y(0)=0, y(1)=1 | J = coth(1) = **1,313035** | perturbação 0,1·sin(πx): J = 1,367383 |
| Ritz com senos (1, 5, 20 modos) | 1,314690 → 1,313076 → **1,313036** | converge por cima para coth(1) |
| Ação do oscilador x = cos t | S = **0** na trajetória verdadeira | perturbação 0,1·sin(2t): S = 0,011781 |
| Geodésica y = ε·sin(πx) | variação primeira **0** no ótimo | ε=0,1: L = 1,024235 > 1 |

<img src="assets/grafico.svg" alt="Braquistócrona em cianotipo: cicloide contra arco e reta, com cotas" width="760">

A curva branca é a cicloide: ela desce mais fundo que o arco e a reta —
e mesmo assim chega primeiro, porque ganha velocidade cedo. O gráfico é
gerado pelo próprio código Forth (`make grafico`) e conferido byte a byte
no CI.

## Como rodar

Requer o **gforth**:

```sh
sudo apt-get install -y gforth
```

(O lançador também procura o gforth em `$GFORTH` e em `~/gforth`.)

```sh
./bin/ara361 --version          # ARA 361 1.0.0
./bin/ara361 demo               # demonstração determinística
./bin/ara361 braquistocrona 2 1 # tempos: cicloide, arco e reta
./bin/ara361 catenaria 2 2.5    # parâmetro a e flecha do cabo
./bin/ara361 catenoide 1 0.5    # área do filme de sabão
./bin/ara361 isoperimetrico 64  # 4πA/L² do polígono regular
./bin/ara361 euler              # Euler-Lagrange e método de Ritz
./bin/ara361 acao 0.1           # ação do oscilador perturbado
./bin/ara361 serve              # interface web em 127.0.0.1:3610
make test                       # 73 testes
```

Saída real de `./bin/ara361 braquistocrona 2 1`:

```
cicloide t = 0.805564 s
arco t = 0.830314 s
reta t = 1.009638 s
```

## Interface web e API

`./bin/ara361 serve [--port 3610]` sobe a folha de desenho em
**127.0.0.1:3610** (só loopback). O gforth base não traz sockets TCP,
então um despachante mínimo em Python (`src/web.py`, só biblioteca padrão)
valida os parâmetros e entrega as respostas calculadas pelo núcleo Forth.

| Rota | Exemplo | Resposta |
|---|---|---|
| `/` | — | página cianotipo com formulário |
| `/api/grafico.svg` | — | braquistócrona gerada pelo Forth |
| `/api/braquistocrona` | `?x=2&h=1` | `{"x":2.000000,"h":1.000000,"cicloide_s":0.805564,"arco_s":0.830314,"reta_s":1.009638}` |
| `/api/catenaria` | `?vao=2&comprimento=2.5` | `{"vao_m":2.000000,"comprimento_m":2.500000,"a_m":0.845505,"flecha_m":0.663594}` |
| `/api/catenoide` | `?r=1&h=0.5` | `{"raio":1.000000,"meia_distancia":0.500000,"area_filme":5.991797,"area_dois_discos":6.283185}` |
| `/api/isoperimetrico` | `?n=6&l=2` | `{"n":6,"perimetro":2.000000,"area":0.288675,"razao_4piA_L2":0.906900}` |

Parâmetros fora do domínio retornam **400**, rota desconhecida **404** e
método diferente de GET **405**.

## Estrutura

```
bin/ara361            lançador (acha o gforth, despacha comandos)
src/variacoes.fth     núcleo matemático em Forth (pilha de floats)
src/demo.fth          demonstração determinística
src/svg.fth           gerador do grafico.svg (cianotipo)
src/pagina.fth        página web (folha de desenho técnico)
src/main.fth          CLI e API JSON
src/web.py            despachante HTTP mínimo (só 127.0.0.1)
tests/testes.fth      73 testes com âncoras conferidas em Python
tools/make_gifs.py    gera demo.gif/print.png da saída real do demo
assets/               logo.svg, grafico.svg, demo.gif, print.png
```

## Ressalvas honestas

- As integrais numéricas usam ponto médio com 20.000 fatias (o arco da
  braquistócrona usa a substituição θ = π + u² para remover a
  singularidade na origem); os valores batem com as âncoras independentes
  a menos de 10⁻⁶.
- O catenoide é calculado no ramo estável (u = h/a abaixo do ponto de
  dobra); para h ≥ 0,6627·R não existe filme conexo e a API responde 400.
  Entre h ≈ 0,53·R e o limite, os dois discos já têm área menor
  (Goldschmidt) — o programa mostra os dois números.
- A ação do oscilador é avaliada em [0, π/2], onde a trajetória verdadeira
  tem ação zero; perturbações que preservam as fronteiras aumentam S.
- O despachante web em Python não calcula nada: só valida parâmetros e
  chama o núcleo Forth. Toda a matemática é Forth.

## Licença

MIT — veja [LICENSE](LICENSE).
