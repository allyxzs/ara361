\ pagina.fth - pagina inicial: folha de desenho tecnico (cianotipo).
\ Sem efeitos: azul profundo, grade fina, linhas brancas, carimbo.
: pagina361 ( -- )
  ." <!DOCTYPE html>" cr
  ." <html lang=" [char] " emit ." pt-BR" [char] " emit
  ." ><head><meta charset=" [char] " emit ." utf-8" [char] " emit ." >" cr
  ." <title>ARA 361 — Cálculo das variações</title>" cr
  ." <style>" cr
  ." body{background:#16394f;color:#f4ecd8;font-family:'Courier New',monospace;margin:0;padding:26px 14px}" cr
  ." .folha{max-width:840px;margin:0 auto;background:#1d4e6b;border:2px solid #f4ecd8;padding:28px 36px 36px}" cr
  ." .etiqueta{font-size:12px;letter-spacing:3px;text-transform:uppercase}" cr
  ." h1{font-size:30px;letter-spacing:1px;margin:8px 0 4px;text-transform:uppercase}" cr
  ." .slogan{font-style:italic;font-size:17px;margin:0 0 6px}" cr
  ." p{line-height:1.6;font-size:15px}" cr
  ." h2{font-size:19px;border-bottom:1px solid #9fc6dd;padding-bottom:5px;margin-top:30px;letter-spacing:1px;text-transform:uppercase}" cr
  ." table{border-collapse:collapse;width:100%;font-size:14px}" cr
  ." td,th{border-bottom:1px solid #2a6284;padding:7px 8px;text-align:left}" cr
  ." label{display:block;font-size:13px;letter-spacing:1px;margin:14px 0 5px;text-transform:uppercase}" cr
  ." select,input{font-family:inherit;font-size:15px;background:#16394f;border:1px solid #f4ecd8;padding:7px 9px;color:#f4ecd8}" cr
  ." button{font-family:inherit;font-size:15px;font-weight:bold;background:#f4ecd8;color:#1d4e6b;border:1px solid #f4ecd8;padding:9px 18px;margin-top:18px;cursor:pointer;letter-spacing:1px}" cr
  ." button:active{background:#9fc6dd}" cr
  ." #resultado{font-size:14px;line-height:1.65;background:#16394f;border:1px solid #9fc6dd;padding:16px 18px;white-space:pre-wrap;min-height:72px;margin-top:20px}" cr
  ." .carimbo{display:inline-block;border:3px solid #f4ecd8;padding:6px 14px;font-weight:bold;font-size:16px;transform:rotate(-7deg);margin:20px 0 4px;letter-spacing:2px}" cr
  ." .rodape{font-size:12px;border-top:1px solid #9fc6dd;margin-top:30px;padding-top:12px}" cr
  ." img{max-width:100%;border:1px solid #9fc6dd}" cr
  ." </style></head><body>" cr
  ." <div class=" [char] " emit ." folha" [char] " emit ." >" cr
  ." <div class=" [char] " emit ." etiqueta" [char] " emit
  ." >Família ARA · desenho nº 361 · allyxzs · esc 1:1</div>" cr
  ." <h1>Cálculo das variações</h1>" cr
  ." <p class=" [char] " emit ." slogan" [char] " emit
  ." >" [char] " emit ." O caminho de menor ação" [char] " emit ." </p>" cr
  ." <p>Entre todos os caminhos possíveis, a natureza escolhe um extremo: a luz o de menor tempo, o cabo o de menor energia, a bolha o de menor área. Esta folha reúne os problemas clássicos — braquistócrona, catenária, catenoide, isoperimétrico, Euler-Lagrange, ação de Hamilton e Ritz — calculados em Forth, com integração numérica e bisseção, sem amostragem.</p>" cr
  ." <img src=" [char] " emit ." /api/grafico.svg" [char] " emit
  ."  alt=" [char] " emit
  ." Braquistócrona: cicloide contra arco e reta" [char] " emit ." >" cr
  ." <h2>Quadro de resultados</h2>" cr
  ." <table><tr><th>problema</th><th>valor</th><th>conferência</th></tr>" cr
  ." <tr><td>braquistócrona (2,-1)</td><td>cicloide 0,806 s</td><td>arco 0,830 s · reta 1,010 s</td></tr>" cr
  ." <tr><td>catenária vão 2, cabo 2,5</td><td>flecha 0,664 m</td><td>comprimento por integral</td></tr>" cr
  ." <tr><td>catenoide R=1, dist. 1</td><td>área 5,992</td><td>dois discos: 6,283</td></tr>" cr
  ." <tr><td>isoperimétrico 64 lados</td><td>4πA/L² = 0,999</td><td>limite círculo = 1</td></tr>" cr
  ." <tr><td>Euler-Lagrange ∫(y'²+y²)</td><td>J = coth(1) = 1,313</td><td>Ritz converge por cima</td></tr>" cr
  ." <tr><td>ação do oscilador</td><td>S = 0 no ótimo</td><td>perturbação aumenta S</td></tr>" cr
  ." </table>" cr
  ." <h2>Consultar o desenho</h2>" cr
  ." <p>Escolha o problema e os parâmetros. A resposta vem da API local, calculada na hora pelo núcleo Forth.</p>" cr
  ." <form id=" [char] " emit ." consulta" [char] " emit ." >" cr
  ." <label for=" [char] " emit ." problema" [char] " emit ." >Problema</label>" cr
  ." <select id=" [char] " emit ." problema" [char] " emit ." >" cr
  ." <option value=" [char] " emit ." braquistocrona" [char] " emit
  ." >Braquistócrona: tempos cicloide/arco/reta</option>" cr
  ." <option value=" [char] " emit ." catenaria" [char] " emit
  ." >Catenária: parâmetro e flecha</option>" cr
  ." <option value=" [char] " emit ." catenoide" [char] " emit
  ." >Catenoide: área do filme</option>" cr
  ." <option value=" [char] " emit ." isoperimetrico" [char] " emit
  ." >Isoperimétrico: polígono regular</option>" cr
  ." </select>" cr
  ." <label for=" [char] " emit ." p1" [char] " emit
  ."  id=" [char] " emit ." rotulo1" [char] " emit ." >Alcance X (m)</label>" cr
  ." <input id=" [char] " emit ." p1" [char] " emit
  ."  type=" [char] " emit ." number" [char] " emit
  ."  step=" [char] " emit ." any" [char] " emit
  ."  value=" [char] " emit ." 2" [char] " emit ." >" cr
  ." <label for=" [char] " emit ." p2" [char] " emit
  ."  id=" [char] " emit ." rotulo2" [char] " emit ." >Queda H (m)</label>" cr
  ." <input id=" [char] " emit ." p2" [char] " emit
  ."  type=" [char] " emit ." number" [char] " emit
  ."  step=" [char] " emit ." any" [char] " emit
  ."  value=" [char] " emit ." 1" [char] " emit ." >" cr
  ." <br><button type=" [char] " emit ." submit" [char] " emit
  ." >CALCULAR</button>" cr
  ." </form>" cr
  ." <div id=" [char] " emit ." resultado" [char] " emit
  ." >O resultado aparece aqui, cotado na folha.</div>" cr
  ." <div class=" [char] " emit ." carimbo" [char] " emit ." >REV. A</div>" cr
  ." <div class=" [char] " emit ." rodape" [char] " emit
  ." >ARA 361 · gforth · servidor local em 127.0.0.1:3610 · API: /api/braquistocrona?x=2&amp;h=1 · /api/catenaria?vao=2&amp;comprimento=2.5 · /api/catenoide?h=0.5 · /api/isoperimetrico?n=6 · /api/grafico.svg</div>" cr
  ." </div>" cr
  ." <script>" cr
  ." var rotulos={braquistocrona:['Alcance X (m)','Queda H (m)'],catenaria:['Vão (m)','Comprimento do cabo (m)'],catenoide:['Raio do anel R','Meia-distância h'],isoperimetrico:['Lados n','Perímetro L']};" cr
  ." var problema=document.getElementById('problema'),p1=document.getElementById('p1'),p2=document.getElementById('p2'),resultado=document.getElementById('resultado');" cr
  ." problema.addEventListener('change',function(){var r=rotulos[problema.value];document.getElementById('rotulo1').textContent=r[0];document.getElementById('rotulo2').textContent=r[1];});" cr
  ." document.getElementById('consulta').addEventListener('submit',function(ev){ev.preventDefault();var p=problema.value,url;" cr
  ." if(p==='braquistocrona')url='/api/braquistocrona?x='+p1.value+'&h='+p2.value;" cr
  ." else if(p==='catenaria')url='/api/catenaria?vao='+p1.value+'&comprimento='+p2.value;" cr
  ." else if(p==='catenoide')url='/api/catenoide?r='+p1.value+'&h='+p2.value;" cr
  ." else url='/api/isoperimetrico?n='+p1.value+'&l='+p2.value;" cr
  ." resultado.textContent='calculando...';" cr
  ." fetch(url).then(function(r){return r.json();}).then(function(j){var linhas=[];for(var k in j){linhas.push(k+': '+j[k]);}resultado.textContent=linhas.join(String.fromCharCode(10));}).catch(function(e){resultado.textContent='erro na consulta: '+e;});});" cr
  ." </script></body></html>" cr ;
