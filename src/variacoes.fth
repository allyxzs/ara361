\ Linguagem principal: Forth.
\ variacoes.fth - nucleo do ARA 361: calculo das variacoes.
\ Braquistocrona, catenaria, catenoide, isoperimetrico, Euler-Lagrange,
\ acao de Hamilton, metodo de Ritz e variacao primeira, em gforth.
\ Convencao: queda H > 0 significa descer H metros a partir da origem.

3.14159265358979e fconstant pi361
9.81e fconstant g361

\ ---------- formatacao decimal fixa ----------
variable fmt-casas variable fmt-total variable fmt-div
: fmt ( f casas -- )
  fmt-casas ! 1 fmt-div !
  fmt-casas @ 0 ?do fmt-div @ 10 * fmt-div ! loop
  fdup f0< if [char] - emit fabs then
  fmt-div @ s>f f* 0.5e f+ f>d d>s fmt-total !
  fmt-total @ fmt-div @ / 0 .r [char] . emit
  fmt-total @ fmt-div @ mod fmt-total !
  fmt-div @ 10 / fmt-div !
  begin fmt-div @ 0> while
    fmt-total @ fmt-div @ / [char] 0 + emit
    fmt-total @ fmt-div @ mod fmt-total !
    fmt-div @ 10 / fmt-div !
  repeat ;
: f2dup ( f1 f2 -- f1 f2 f1 f2 ) fover fover ;
: fmt6 ( f -- ) 6 fmt ;
: fmt3 ( f -- ) 3 fmt ;
: fmt1 ( f -- ) 1 fmt ;

\ ---------- braquistocrona ----------
\ Cicloide x=R(t-sin t), y=-R(1-cos t) de (0,0) a (X,-H):
\ (1-cos tf)/(tf-sin tf)=H/X, R=X/(tf-sin tf), tempo=tf*sqrt(R/g).
fvariable v-x fvariable v-h fvariable v-lo fvariable v-hi fvariable v-mid
: brach-tf ( X H -- tf )
  v-h f! v-x f!
  0.000000001e v-lo f! pi361 2e f* 0.000000001e f- v-hi f!
  200 0 do
    v-lo f@ v-hi f@ f+ 2e f/ v-mid f!
    1e v-mid f@ fcos f- v-mid f@ v-mid f@ fsin f- f/
    v-h f@ v-x f@ f/ f> if v-mid f@ v-lo f! else v-mid f@ v-hi f! then
  loop v-lo f@ v-hi f@ f+ 2e f/ ;
: brach-R ( X H -- R )
  v-h f! v-x f! v-x f@ v-h f@ brach-tf
  fdup fsin f- v-x f@ fswap f/ ;
: brach-tempo ( X H -- t )
  v-h f! v-x f!
  v-x f@ v-h f@ brach-tf
  v-x f@ v-h f@ brach-R g361 f/ fsqrt f* ;
: reta-tempo ( X H -- t ) \ sqrt(2(X^2+H^2)/(gH))
  v-h f! v-x f!
  v-x f@ fdup f* v-h f@ fdup f* f+ 2e f*
  g361 v-h f@ f* f/ fsqrt ;
\ Arco de circulo por (0,0) e (X,-H), tangente vertical na origem:
\ centro (Rc,0), Rc=(X^2+H^2)/(2X); tempo por integral numerica.
fvariable a-rc fvariable a-thb fvariable a-soma fvariable a-th
: arco-tempo ( X H -- t )
  v-h f! v-x f!
  v-x f@ fdup f* v-h f@ fdup f* f+ 2e v-x f@ f* f/ a-rc f!
  v-h f@ fnegate v-x f@ a-rc f@ f- fatan2
  fdup f0< if pi361 2e f* f+ then a-thb f!
  \ substituicao theta=pi+u^2 remove a singularidade em A
  0e a-soma f!
  20000 0 do
    a-thb f@ pi361 f- fsqrt i s>f 0.5e f+ 20000e f/ f* a-th f! \ u
    pi361 a-th f@ fdup f* f+ fsin fnegate a-rc f@ f*     \ queda
    2e g361 f* f* fsqrt
    a-rc f@ 2e a-th f@ f* f* a-thb f@ pi361 f- fsqrt 20000e f/ f*
    fswap f/ a-soma f@ f+ a-soma f!
  loop a-soma f@ ;
\ Ponto da cicloide otimizada (para o grafico): fracao s em [0,1]
fvariable c-tf fvariable c-r fvariable c-s
: cicloide-ponto ( X H s -- x y )
  c-s f! v-h f! v-x f!
  v-x f@ v-h f@ brach-tf c-tf f!
  v-x f@ v-h f@ brach-R c-r f!
  c-s f@ c-tf f@ f* v-mid f!          \ t = s*tf
  c-r f@ v-mid f@ v-mid f@ fsin f- f*    \ x
  c-r f@ 1e v-mid f@ fcos f- f* fnegate ; \ y

\ ---------- catenaria ----------
\ Cabo de comprimento Lc sobre vao S: sinh(u)/u = Lc/S, u=S/(2a),
\ flecha = a(cosh u - 1). Resolve u por bissecao.
fvariable k-s fvariable k-l fvariable k-u
: catenaria-u ( S Lc -- u )
  k-l f! k-s f!
  0.000000001e v-lo f! 20e v-hi f!
  200 0 do
    v-lo f@ v-hi f@ f+ 2e f/ v-mid f!
    v-mid f@ fsinh v-mid f@ f/ k-l f@ k-s f@ f/ f<
    if v-mid f@ v-lo f! else v-mid f@ v-hi f! then
  loop v-lo f@ v-hi f@ f+ 2e f/ ;
: catenaria-a ( S Lc -- a )
  k-l f! k-s f! k-s f@ 2e k-s f@ k-l f@ catenaria-u f* f/ ;
: catenaria-flecha ( S Lc -- flecha )
  k-l f! k-s f!
  k-s f@ k-l f@ catenaria-a
  k-s f@ k-l f@ catenaria-u fcosh 1e f- f* ;
\ Comprimento conferido por integral de sqrt(1+sinh^2(x/a)) em [-S/2,S/2]
fvariable k-a fvariable k-soma fvariable k-x
: catenaria-comprimento-integral ( S Lc -- L )
  k-l f! k-s f! k-s f@ k-l f@ catenaria-a k-a f!
  0e k-soma f!
  20000 0 do
    k-s f@ 2e f/ fnegate k-s f@ i s>f 0.5e f+ 20000e f/ f* f+ k-x f!
    1e k-x f@ k-a f@ f/ fsinh fdup f* f+ fsqrt
    k-s f@ 20000e f/ f* k-soma f@ f+ k-soma f!
  loop k-soma f@ ;

\ ---------- catenoide (filme de sabao) ----------
\ Aneis de raio R a distancia 2h: x=a cosh(z/a), R=a cosh(h/a).
\ Ramo estavel: u=h/a em (0,u*), u* tanh u*=1. Area fechada abaixo.
fvariable d-r fvariable d-h
: catenoide-u ( R h -- u )
  d-h f! d-r f!
  0.000001e v-lo f! 1.19967864e v-hi f!
  200 0 do
    v-lo f@ v-hi f@ f+ 2e f/ v-mid f!
    v-mid f@ fcosh v-mid f@ f/ d-r f@ d-h f@ f/ f>
    if v-mid f@ v-lo f! else v-mid f@ v-hi f! then
  loop v-lo f@ v-hi f@ f+ 2e f/ ;
: catenoide-a ( R h -- a )
  d-h f! d-r f! d-h f@ d-r f@ d-h f@ catenoide-u f/ ;
: catenoide-area ( R h -- area ) \ 2 pi a (h + a/2 sinh(2u))
  d-h f! d-r f!
  2e pi361 f* d-r f@ d-h f@ catenoide-a f*
  d-h f@ d-r f@ d-h f@ catenoide-a 2e f/
  d-r f@ d-h f@ catenoide-u 2e f* fsinh f* f+ f* ;
: goldschmidt-area ( R -- area ) fdup f* 2e pi361 f* f* ;

\ ---------- isoperimetrico ----------
\ Poligono regular de n lados, perimetro L: A = L^2/(4 n tan(pi/n)).
variable iso-n
: iso-area ( n L -- A )
  iso-n ! fdup f* iso-n @ s>f fdup pi361 fswap f/ ftan f* 4e f* f/ ;
: iso-razao ( n -- 4piA/L^2 com L=1 )
  1e iso-area 4e pi361 f* f* ;

\ ---------- Euler-Lagrange: J[y]=int_0^1 (y'^2+y^2), y(0)=0,y(1)=1
\ Solucao y=sinh(x)/sinh(1), J minimo = coth(1).
: el-y ( x -- y ) fsinh 1e fsinh f/ ;
: el-J-exato ( -- J ) 1e fcosh 1e fsinh f/ ;
\ J numerico de y + eps*sin(pi x) (perturbacao que preserva fronteiras)
fvariable e-eps fvariable e-soma fvariable e-x
: el-J-perturbado ( eps -- J )
  e-eps f! 0e e-soma f!
  20000 0 do
    i s>f 0.5e f+ 20000e f/ e-x f!
    e-x f@ el-y e-eps f@ pi361 e-x f@ f* fsin f* f+ fdup f*
    e-x f@ fcosh 1e fsinh f/ e-eps f@ pi361 f* pi361 e-x f@ f* fcos f* f+
    fdup f* f+ 20000e f/ e-soma f@ f+ e-soma f!
  loop e-soma f@ ;

\ ---------- Ritz/Galerkin com base de senos ----------
\ y = x + soma a_k sin(k pi x); a_k otimo fechado, J(m) decresce a coth(1).
variable r-k fvariable r-akk fvariable r-bk
: ritz-coef ( k -- a_k )
  r-k !
  r-k @ s>f pi361 f* fdup f* 1e f+ 2e f/ r-akk f!
  r-k @ 2 mod 0= if 1e else -1e then
  r-k @ s>f pi361 f* f/ fnegate 2e f* r-bk f!
  r-bk f@ 2e r-akk f@ f* f/ fnegate ;
fvariable r-j fvariable r-ak
: ritz-J ( m -- J )
  4e 3e f/ r-j f!
  dup 1+ 1 do
    i ritz-coef r-ak f!
    i s>f pi361 f* fdup f* 1e f+ 2e f/ r-ak f@ fdup f* f*
    i 2 mod 0= if 1e else -1e then i s>f pi361 f* f/ fnegate 2e f*
    r-ak f@ f* f+ r-j f@ f+ r-j f!
  loop drop r-j f@ ;

\ ---------- acao de Hamilton (oscilador) ----------
\ x=cos t em [0,pi/2], S=int 1/2(x'^2-x^2)=0; perturbar eps*sin(2t).
fvariable h-eps fvariable h-soma fvariable h-t
: acao-perturbada ( eps -- S )
  h-eps f! 0e h-soma f!
  20000 0 do
    pi361 2e f/ i s>f 0.5e f+ 20000e f/ f* h-t f!
    h-t f@ fsin fnegate h-eps f@ 2e f* 2e h-t f@ f* fcos f* f+ fdup f*
    h-t f@ fcos h-eps f@ 2e h-t f@ f* fsin f* f+ fdup f* f-
    0.5e f* pi361 2e f/ 20000e f/ f* h-soma f@ f+ h-soma f!
  loop h-soma f@ ;

\ ---------- geodesica: comprimento de y=eps*sin(pi x), x em [0,1]
fvariable g-eps fvariable g-soma fvariable g-x
: comprimento-perturbado ( eps -- L )
  g-eps f! 0e g-soma f!
  20000 0 do
    i s>f 0.5e f+ 20000e f/ g-x f!
    1e g-eps f@ pi361 f* pi361 g-x f@ f* fcos f* fdup f* f+ fsqrt
    20000e f/ g-soma f@ f+ g-soma f!
  loop g-soma f@ ;
\ Variacao primeira no otimo (diferenca centrada): deve ser ~0.
: variacao-primeira ( eps -- dL/deps )
  fdup v-mid f! comprimento-perturbado
  v-mid f@ fnegate comprimento-perturbado f- 2e v-mid f@ f* f/ ;
