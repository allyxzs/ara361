\ demo.fth - demonstracao deterministica do ARA 361.
: demo361 ( -- )
  ." ARA 361 — Cálculo das variações em Forth" cr
  ." " [char] " emit ." O caminho de menor ação" [char] " emit cr cr
  ." == Braquistócrona: de (0,0) a (2,-1), g = 9,81 ==" cr
  ."   cicloide: t = " 2e 1e brach-tempo fmt6 ."  s" cr
  ."   arco de círculo: t = " 2e 1e arco-tempo fmt6 ."  s" cr
  ."   reta: t = " 2e 1e reta-tempo fmt6 ."  s" cr
  ."   a curva que desce mais fundo chega primeiro" cr cr
  ." == Catenária: vão 2 m, cabo de 2,5 m ==" cr
  ."   parâmetro a = " 2e 2.5e catenaria-a fmt6 ."  m" cr
  ."   flecha = " 2e 2.5e catenaria-flecha fmt6 ."  m" cr
  ."   comprimento por integral = "
  2e 2.5e catenaria-comprimento-integral fmt6 ."  m" cr cr
  ." == Catenoide: anéis de raio 1, distância 1 ==" cr
  ."   área do filme = " 1e 0.5e catenoide-area fmt6 cr
  ."   dois discos (Goldschmidt) = " 1e goldschmidt-area fmt6 cr cr
  ." == Isoperimétrico: 4πA/L² do polígono regular ==" cr
  ."   triângulo = " 3 iso-razao fmt6
  ."   hexágono = " 6 iso-razao fmt6
  ."   64 lados = " 64 iso-razao fmt6 cr
  ."   o círculo (limite) = 1" cr cr
  ." == Euler-Lagrange: J = ∫(y'²+y²), y(0)=0, y(1)=1 ==" cr
  ."   solução sinh(x)/sinh(1), J = coth(1) = " el-J-exato fmt6 cr
  ."   perturbando com 0,1·sin(πx): J = " 0.1e el-J-perturbado fmt6 cr
  ."   Ritz com 1, 5 e 20 senos: "
  1 ritz-J fmt6 space 5 ritz-J fmt6 space 20 ritz-J fmt6 cr cr
  ." == Ação de Hamilton: oscilador x = cos t ==" cr
  ."   ação na trajetória verdadeira = " 0e acao-perturbada fmt6 cr
  ."   perturbando com 0,1·sin(2t): S = " 0.1e acao-perturbada fmt6 cr cr
  ." == Geodésica: comprimento de y = ε·sin(πx) ==" cr
  ."   ε = 0: L = " 0e comprimento-perturbado fmt6
  ."   ε = 0,1: L = " 0.1e comprimento-perturbado fmt6 cr
  ."   variação primeira no ótimo = "
  0.01e variacao-primeira fmt6 ."  (zero: é extremo)" cr ;
