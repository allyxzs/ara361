\ testes.fth - harness proprio do ARA 361 (sem framework externo).
\ Rode com `make test`. Sai com 0 se tudo passar, 1 se algo falhar.
\ Ancoras conferidas independentemente em Python.

variable t-total variable t-falhas
: verifica ( addr u flag -- )
  t-total @ 1+ t-total !
  if 2drop else t-falhas @ 1+ t-falhas !
    ." FALHOU: " type cr then ;
: perto ( addr u f1 f2 tol -- ) \ |f1-f2| < tol
  frot frot f- fabs fswap f< verifica ;
: maior ( addr u f1 f2 -- ) f> verifica ;
: menor ( addr u f1 f2 -- ) f< verifica ;

\ ----- braquistocrona -----
s" cicloide (1,1)" 1e 1e brach-tempo 0.582895e 0.000001e perto
s" reta (1,1)" 1e 1e reta-tempo 0.638551e 0.000001e perto
s" arco (1,1)" 1e 1e arco-tempo 0.591960e 0.000001e perto
s" cicloide (2,1)" 2e 1e brach-tempo 0.805564e 0.000001e perto
s" arco (2,1)" 2e 1e arco-tempo 0.830314e 0.000001e perto
s" reta (2,1)" 2e 1e reta-tempo 1.009638e 0.000001e perto
s" cicloide (1,0.5)" 1e 0.5e brach-tempo 0.569620e 0.000001e perto
s" cicloide (3,2)" 3e 2e brach-tempo 0.980435e 0.000001e perto
s" R (1,1)" 1e 1e brach-R 0.572917e 0.000001e perto
s" tf (1,1)" 1e 1e brach-tf 2.412011e 0.000001e perto
s" cicloide vence arco (2,1)"
  2e 1e arco-tempo 2e 1e brach-tempo maior
s" arco vence reta (2,1)"
  2e 1e reta-tempo 2e 1e arco-tempo maior
s" cicloide vence reta (3,2)"
  3e 2e reta-tempo 3e 2e brach-tempo maior
s" ponto final da cicloide x"
  2e 1e 1e cicloide-ponto fdrop 2e 0.000001e perto
s" ponto final da cicloide y"
  2e 1e 1e cicloide-ponto fnip -1e 0.000001e perto
s" ponto inicial da cicloide"
  2e 1e 0e cicloide-ponto fabs fswap fabs f+ 0e 0.000001e perto
\ fnip nao existe em todo Forth; definido abaixo se faltar nao da:
\ (o teste acima usa fnip do gforth)

\ ----- catenaria -----
s" catenaria a (2,2.5)" 2e 2.5e catenaria-a 0.845505e 0.000001e perto
s" catenaria flecha (2,2.5)"
  2e 2.5e catenaria-flecha 0.663594e 0.000001e perto
s" catenaria u (2,2.5)" 2e 2.5e catenaria-u 1.182726e 0.000001e perto
s" catenaria flecha (4,5)"
  4e 5e catenaria-flecha 1.327188e 0.000001e perto
s" catenaria flecha (2,3)"
  2e 3e catenaria-flecha 1.005267e 0.000001e perto
s" catenaria a (10,12)" 10e 12e catenaria-a 4.695415e 0.000001e perto
s" comprimento por integral (2,2.5)"
  2e 2.5e catenaria-comprimento-integral 2.5e 0.00001e perto
s" comprimento por integral (4,5)"
  4e 5e catenaria-comprimento-integral 5e 0.00001e perto
s" flecha cresce com o cabo"
  2e 3e catenaria-flecha 2e 2.5e catenaria-flecha maior

\ ----- catenoide -----
s" catenoide area h=0.3" 1e 0.3e catenoide-area 3.711435e 0.000001e perto
s" catenoide area h=0.5" 1e 0.5e catenoide-area 5.991797e 0.000001e perto
s" catenoide a h=0.5" 1e 0.5e catenoide-a 0.848338e 0.000001e perto
s" goldschmidt R=1" 1e goldschmidt-area 6.283185e 0.000001e perto
s" goldschmidt R=2" 2e goldschmidt-area 25.132741e 0.000001e perto
s" filme vence discos h=0.5"
  1e goldschmidt-area 1e 0.5e catenoide-area maior
s" discos vencem h=0.6 (Goldschmidt)"
  1e 0.6e catenoide-area 1e goldschmidt-area maior

\ ----- isoperimetrico -----
s" iso n=3" 3 iso-razao 0.604600e 0.000001e perto
s" iso n=4" 4 iso-razao 0.785398e 0.000001e perto
s" iso n=5" 5 iso-razao 0.864806e 0.000001e perto
s" iso n=6" 6 iso-razao 0.906900e 0.000001e perto
s" iso n=8" 8 iso-razao 0.948059e 0.000001e perto
s" iso n=12" 12 iso-razao 0.977049e 0.000001e perto
s" iso n=64" 64 iso-razao 0.999197e 0.000001e perto
s" iso area quadrado L=2" 4 2e iso-area 0.25e 0.000001e perto
s" iso razao < 1 (n=100)" 100 iso-razao 1e menor
s" iso razao cresce" 12 iso-razao 6 iso-razao maior
s" iso razao cresce 64>12" 64 iso-razao 12 iso-razao maior

\ ----- Euler-Lagrange e Ritz -----
s" J exato coth(1)" el-J-exato 1.313035e 0.000001e perto
s" y(0.5)=sinh(.5)/sinh(1)" 0.5e el-y 0.443409e 0.000001e perto
s" y(0)=0" 0e el-y 0e 0.000001e perto
s" y(1)=1" 1e el-y 1e 0.000001e perto
s" J perturbado eps=0" 0e el-J-perturbado el-J-exato 0.00001e perto
s" J perturbado eps=0.1"
  0.1e el-J-perturbado 1.367383e 0.000001e perto
s" J perturbado eps=-0.1 igual"
  -0.1e el-J-perturbado 0.1e el-J-perturbado 0.00001e perto
s" perturbacao aumenta J"
  0.1e el-J-perturbado el-J-exato maior
s" ritz coef 1" 1 ritz-coef -0.058569e 0.000001e perto
s" ritz coef 2" 2 ritz-coef 0.007864e 0.000001e perto
s" ritz J(1)" 1 ritz-J 1.314690e 0.000001e perto
s" ritz J(2)" 2 ritz-J 1.313439e 0.000001e perto
s" ritz J(5)" 5 ritz-J 1.313076e 0.000001e perto
s" ritz J(20)" 20 ritz-J 1.313036e 0.000001e perto
s" ritz acima do exato" 5 ritz-J el-J-exato maior
s" ritz decresce" 1 ritz-J 5 ritz-J maior
s" ritz decresce 20<5" 5 ritz-J 20 ritz-J maior

\ ----- acao de Hamilton -----
s" acao verdadeira = 0" 0e acao-perturbada 0e 0.00001e perto
s" acao eps=0.1" 0.1e acao-perturbada 0.011781e 0.000001e perto
s" acao eps=-0.1" -0.1e acao-perturbada 0.011781e 0.000001e perto
s" acao eps=0.5" 0.5e acao-perturbada 0.294524e 0.000001e perto
s" perturbacao aumenta a acao" 0.1e acao-perturbada 0e maior

\ ----- geodesica / variacao primeira -----
s" comprimento eps=0" 0e comprimento-perturbado 1e 0.00001e perto
s" comprimento eps=0.01"
  0.01e comprimento-perturbado 1.000247e 0.000001e perto
s" comprimento eps=0.1"
  0.1e comprimento-perturbado 1.024235e 0.000001e perto
s" variacao primeira ~ 0"
  0.01e variacao-primeira 0e 0.000001e perto
s" comprimento simetrico"
  -0.1e comprimento-perturbado 0.1e comprimento-perturbado 0.00001e perto

\ ----- formatacao -----
\ (fmt e conferido visualmente no demo; aqui so nao quebra)
s" pi" pi361 3.141593e 0.000001e perto
s" g" g361 9.81e 0.000001e perto

\ ----- grafico commitado existe e e SVG -----
: grafico-existe ( -- flag )
  s" ARA361_HOME" getenv dup 0= if 2drop s" ." then
  s" /assets/grafico.svg" s+
  r/o open-file if drop false else close-file drop true then ;
s" assets/grafico.svg existe" grafico-existe verifica

: relatorio361 ( -- )
  t-total @ t-falhas @ - 0 .r 47 emit t-total @ 0 .r
  ."  testes passaram" cr
  t-falhas @ 0> if t-falhas @ . ." falha(s)!" cr 1 (bye) then
  bye ;
relatorio361
