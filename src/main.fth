\ main.fth - ponto de entrada e CLI do ARA 361.
\ O lancador carrega variacoes/demo/svg/pagina antes deste arquivo;
\ os argumentos do usuario ficam em argc/arg (arg 1 em diante).

: comando? ( addr u -- flag ) 1 arg compare 0= ;
fvariable m-padrao
: float-arg ( n padrao -- f )
  m-padrao f! dup argc @ < if
    dup arg >float if drop else m-padrao f@ then
  else drop m-padrao f@ then ;
variable m-n
: int-arg ( n padrao -- m )
  m-n ! dup argc @ < if
    dup arg 0 0 2swap >number 2drop drop
    dup 0= if drop m-n @ then
  else drop m-n @ then ;
: ajuda361 ( -- )
  ." ARA 361 — Cálculo das variações em Forth" cr
  ." Uso: ./bin/ara361 <comando> [argumentos]" cr
  ." Comandos:" cr
  ."   --version              mostra a versão" cr
  ."   demo                   demonstração determinística" cr
  ."   braquistocrona [X H]   tempos cicloide/arco/reta" cr
  ."   catenaria [vão cabo]   parâmetro a e flecha" cr
  ."   catenoide [R h]        área do filme de sabão" cr
  ."   isoperimetrico [n]     4πA/L² do polígono regular" cr
  ."   euler                  Euler-Lagrange e Ritz" cr
  ."   acao [eps]             ação do oscilador perturbado" cr
  ."   serve [--port 3610]    interface web em 127.0.0.1" cr ;
: principal361 ( -- )
  argc @ 2 < if ajuda361 1 (bye) then
  s" --version" comando? if ." ARA 361 1.0.0" cr bye then
  s" demo" comando? if demo361 bye then
  s" grafico" comando? if grafico361 bye then
  s" pagina" comando? if pagina361 bye then
  s" braquistocrona" comando? if
    2 2e float-arg 3 1e float-arg
    f2dup ." cicloide t = " brach-tempo fmt6 ."  s" cr
    f2dup ." arco t = " arco-tempo fmt6 ."  s" cr
    ." reta t = " reta-tempo fmt6 ."  s" cr bye then
  s" catenaria" comando? if
    2 2e float-arg 3 2.5e float-arg
    f2dup ." a = " catenaria-a fmt6 ."  m" cr
    ." flecha = " catenaria-flecha fmt6 ."  m" cr bye then
  s" catenoide" comando? if
    2 1e float-arg 3 0.5e float-arg
    f2dup ." área do filme = " catenoide-area fmt6 cr
    fdrop ." dois discos = " goldschmidt-area fmt6 cr bye then
  s" isoperimetrico" comando? if
    2 6 int-arg dup ." n = " . cr
    ." 4πA/L² = " iso-razao fmt6 cr bye then
  s" euler" comando? if
    ." J exato = coth(1) = " el-J-exato fmt6 cr
    ." J perturbado (0,1) = " 0.1e el-J-perturbado fmt6 cr
    ." Ritz 1/5/20 = " 1 ritz-J fmt6 space
    5 ritz-J fmt6 space 20 ritz-J fmt6 cr bye then
  s" acao" comando? if
    2 0.1e float-arg ." S = " acao-perturbada fmt6 cr bye then
  \ ----- API JSON (a interface web despacha para ca) -----
  s" api-braquistocrona" comando? if
    2 2e float-arg 3 1e float-arg
    ." {" [char] " emit ." x" [char] " emit ." :" f2dup fdrop fmt6
    ." ," [char] " emit ." h" [char] " emit ." :" fdup fmt6
    ." ," [char] " emit ." cicloide_s" [char] " emit ." :"
    f2dup brach-tempo fmt6
    ." ," [char] " emit ." arco_s" [char] " emit ." :"
    f2dup arco-tempo fmt6
    ." ," [char] " emit ." reta_s" [char] " emit ." :"
    reta-tempo fmt6 ." }" cr bye then
  s" api-catenaria" comando? if
    2 2e float-arg 3 2.5e float-arg
    ." {" [char] " emit ." vao_m" [char] " emit ." :" f2dup fdrop fmt6
    ." ," [char] " emit ." comprimento_m" [char] " emit ." :" fdup fmt6
    ." ," [char] " emit ." a_m" [char] " emit ." :"
    f2dup catenaria-a fmt6
    ." ," [char] " emit ." flecha_m" [char] " emit ." :"
    catenaria-flecha fmt6 ." }" cr bye then
  s" api-catenoide" comando? if
    2 1e float-arg 3 0.5e float-arg
    ." {" [char] " emit ." raio" [char] " emit ." :" f2dup fdrop fmt6
    ." ," [char] " emit ." meia_distancia" [char] " emit ." :" fdup fmt6
    ." ," [char] " emit ." area_filme" [char] " emit ." :"
    f2dup catenoide-area fmt6
    ." ," [char] " emit ." area_dois_discos" [char] " emit ." :"
    fdrop goldschmidt-area fmt6 ." }" cr bye then
  s" api-isoperimetrico" comando? if
    2 6 int-arg m-n ! 3 1e float-arg m-padrao f!
    ." {" [char] " emit ." n" [char] " emit ." :" m-n @ 0 .r
    ." ," [char] " emit ." perimetro" [char] " emit ." :" m-padrao f@ fmt6
    ." ," [char] " emit ." area" [char] " emit ." :"
    m-n @ m-padrao f@ iso-area fmt6
    ." ," [char] " emit ." razao_4piA_L2" [char] " emit ." :"
    m-n @ iso-razao fmt6 ." }" cr bye then
  ajuda361 1 (bye) ;
principal361
