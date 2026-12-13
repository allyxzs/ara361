\ svg.fth - grafico.svg gerado pelo codigo Forth.
\ Identidade: cianotipo de engenharia - azul profundo, linhas brancas,
\ grade fina, cotas e carimbo REV. A.
: px ( x -- px ) 250e f* 110e f+ ;
: py ( y -- py ) fnegate 180e f* 80e f+ ;
fvariable l-x1 fvariable l-y1 fvariable l-x2 fvariable l-y2
\ linha-svg: pilha de floats x1 y1 x2 y2, depois cor (addr u) e tracejado
: linha-svg ( x1 y1 x2 y2 cor-addr cor-u tracejado -- )
  >r l-y2 f! l-x2 f! l-y1 f! l-x1 f!
  ."   <line x1=" [char] " emit l-x1 f@ px fmt1 [char] " emit
  ."  y1=" [char] " emit l-y1 f@ py fmt1 [char] " emit
  ."  x2=" [char] " emit l-x2 f@ px fmt1 [char] " emit
  ."  y2=" [char] " emit l-y2 f@ py fmt1 [char] " emit
  ."  stroke=" [char] " emit type [char] " emit
  ."  stroke-width=" [char] " emit ." 2" [char] " emit
  r> if ."  stroke-dasharray=" [char] " emit ." 6 5" [char] " emit then
  ." />" cr ;
: grafico361 ( -- )
  ." <svg xmlns=" [char] " emit ." http://www.w3.org/2000/svg" [char] " emit
  ."  width=" [char] " emit ." 760" [char] " emit
  ."  height=" [char] " emit ." 420" [char] " emit
  ."  viewBox=" [char] " emit ." 0 0 760 420" [char] " emit ." >" cr
  ."   <rect width=" [char] " emit ." 760" [char] " emit
  ."  height=" [char] " emit ." 420" [char] " emit
  ."  fill=" [char] " emit ." #1d4e6b" [char] " emit ." />" cr
  \ grade fina do cianotipo
  20 0 do
    ."   <line x1=" [char] " emit i 38 * 0 .r [char] " emit
    ."  y1=" [char] " emit ." 0" [char] " emit
    ."  x2=" [char] " emit i 38 * 0 .r [char] " emit
    ."  y2=" [char] " emit ." 420" [char] " emit
    ."  stroke=" [char] " emit ." #2a6284" [char] " emit
    ."  stroke-width=" [char] " emit ." 1" [char] " emit ." />" cr
  loop
  12 0 do
    ."   <line x1=" [char] " emit ." 0" [char] " emit
    ."  y1=" [char] " emit i 38 * 0 .r [char] " emit
    ."  x2=" [char] " emit ." 760" [char] " emit
    ."  y2=" [char] " emit i 38 * 0 .r [char] " emit
    ."  stroke=" [char] " emit ." #2a6284" [char] " emit
    ."  stroke-width=" [char] " emit ." 1" [char] " emit ." />" cr
  loop
  ."   <rect x=" [char] " emit ." 12" [char] " emit
  ."  y=" [char] " emit ." 12" [char] " emit
  ."  width=" [char] " emit ." 736" [char] " emit
  ."  height=" [char] " emit ." 396" [char] " emit
  ."  fill=" [char] " emit ." none" [char] " emit
  ."  stroke=" [char] " emit ." #f4ecd8" [char] " emit
  ."  stroke-width=" [char] " emit ." 2" [char] " emit ." />" cr
  ."   <text x=" [char] " emit ." 380" [char] " emit
  ."  y=" [char] " emit ." 44" [char] " emit
  ."  fill=" [char] " emit ." #f4ecd8" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 23" [char] " emit
  ."  font-weight=" [char] " emit ." bold" [char] " emit
  ."  letter-spacing=" [char] " emit ." 2" [char] " emit
  ."  text-anchor=" [char] " emit ." middle" [char] " emit
  ." >BRAQUISTÓCRONA — O CAMINHO DE MENOR AÇÃO</text>" cr
  \ reta tracejada de (0,0) a (2,-1)
  0e 0e 2e -1e s" #f4ecd8" true linha-svg
  \ arco de circulo (pontos): Rc=1.25, theta de pi a 5.355890
  40 0 do
    1.25e 1.25e pi361 5.355890e pi361 f- i s>f 40e f/ f* f+ fcos f* f+
    1.25e pi361 5.355890e pi361 f- i s>f 40e f/ f* f+ fsin f*
    1.25e 1.25e pi361 5.355890e pi361 f- i 1+ s>f 40e f/ f* f+ fcos f* f+
    1.25e pi361 5.355890e pi361 f- i 1+ s>f 40e f/ f* f+ fsin f*
    s" #9fc6dd" false linha-svg
  loop
  \ cicloide (branca, grossa via segmentos)
  40 0 do
    2e 1e i s>f 40e f/ cicloide-ponto
    2e 1e i 1+ s>f 40e f/ cicloide-ponto
    s" #ffffff" false linha-svg
  loop
  \ pontos A e B
  ."   <circle cx=" [char] " emit ." 110.0" [char] " emit
  ."  cy=" [char] " emit ." 80.0" [char] " emit
  ."  r=" [char] " emit ." 6" [char] " emit
  ."  fill=" [char] " emit ." #1d4e6b" [char] " emit
  ."  stroke=" [char] " emit ." #ffffff" [char] " emit
  ."  stroke-width=" [char] " emit ." 2" [char] " emit ." />" cr
  ."   <circle cx=" [char] " emit ." 610.0" [char] " emit
  ."  cy=" [char] " emit ." 260.0" [char] " emit
  ."  r=" [char] " emit ." 6" [char] " emit
  ."  fill=" [char] " emit ." #1d4e6b" [char] " emit
  ."  stroke=" [char] " emit ." #ffffff" [char] " emit
  ."  stroke-width=" [char] " emit ." 2" [char] " emit ." />" cr
  ."   <text x=" [char] " emit ." 92" [char] " emit
  ."  y=" [char] " emit ." 72" [char] " emit
  ."  fill=" [char] " emit ." #ffffff" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 16" [char] " emit ." >A</text>" cr
  ."   <text x=" [char] " emit ." 622" [char] " emit
  ."  y=" [char] " emit ." 266" [char] " emit
  ."  fill=" [char] " emit ." #ffffff" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 16" [char] " emit ." >B</text>" cr
  \ legenda com tempos
  ."   <text x=" [char] " emit ." 130" [char] " emit
  ."  y=" [char] " emit ." 330" [char] " emit
  ."  fill=" [char] " emit ." #ffffff" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 15" [char] " emit
  ." >cicloide t=" 2e 1e brach-tempo fmt3 ."  s</text>" cr
  ."   <text x=" [char] " emit ." 130" [char] " emit
  ."  y=" [char] " emit ." 354" [char] " emit
  ."  fill=" [char] " emit ." #9fc6dd" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 15" [char] " emit
  ." >arco t=" 2e 1e arco-tempo fmt3 ."  s</text>" cr
  ."   <text x=" [char] " emit ." 130" [char] " emit
  ."  y=" [char] " emit ." 378" [char] " emit
  ."  fill=" [char] " emit ." #f4ecd8" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 15" [char] " emit
  ." >reta t=" 2e 1e reta-tempo fmt3 ."  s</text>" cr
  \ cota horizontal 2,00 m
  ."   <line x1=" [char] " emit ." 110" [char] " emit
  ."  y1=" [char] " emit ." 300" [char] " emit
  ."  x2=" [char] " emit ." 610" [char] " emit
  ."  y2=" [char] " emit ." 300" [char] " emit
  ."  stroke=" [char] " emit ." #f4ecd8" [char] " emit
  ."  stroke-width=" [char] " emit ." 1" [char] " emit ." />" cr
  ."   <text x=" [char] " emit ." 360" [char] " emit
  ."  y=" [char] " emit ." 292" [char] " emit
  ."  fill=" [char] " emit ." #f4ecd8" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 14" [char] " emit
  ."  text-anchor=" [char] " emit ." middle" [char] " emit
  ." >2,00 m</text>" cr
  \ carimbo
  ."   <g transform=" [char] " emit ." rotate(-7 640 360)" [char] " emit ." >" cr
  ."   <rect x=" [char] " emit ." 566" [char] " emit
  ."  y=" [char] " emit ." 338" [char] " emit
  ."  width=" [char] " emit ." 148" [char] " emit
  ."  height=" [char] " emit ." 40" [char] " emit
  ."  fill=" [char] " emit ." none" [char] " emit
  ."  stroke=" [char] " emit ." #f4ecd8" [char] " emit
  ."  stroke-width=" [char] " emit ." 2" [char] " emit ." />" cr
  ."   <text x=" [char] " emit ." 640" [char] " emit
  ."  y=" [char] " emit ." 364" [char] " emit
  ."  fill=" [char] " emit ." #f4ecd8" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 17" [char] " emit
  ."  font-weight=" [char] " emit ." bold" [char] " emit
  ."  text-anchor=" [char] " emit ." middle" [char] " emit
  ." >REV. A</text>" cr
  ."   </g>" cr
  ."   <text x=" [char] " emit ." 40" [char] " emit
  ."  y=" [char] " emit ." 402" [char] " emit
  ."  fill=" [char] " emit ." #f4ecd8" [char] " emit
  ."  font-family=" [char] " emit ." Courier New, monospace" [char] " emit
  ."  font-size=" [char] " emit ." 13" [char] " emit
  ." >ARA 361 — CÁLCULO DAS VARIAÇÕES EM FORTH · ESC 1:1</text>" cr
  ." </svg>" cr ;
