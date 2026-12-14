# language: pt
Funcionalidade: Catálogo de produtos
  Como visitante, quero explorar o catálogo para escolher um produto.

  @C41 @Web
  Cenário: C41 – abro o catálogo web
    Dado que há a seguinte condição: produtos publicados
    Quando abro o catálogo web
    Então vejo ao menos um produto

  @C42 @Web
  Cenário: C42 – abro sua página
    Dado que há a seguinte condição: jaqueta Ingrid publicada
    Quando abro sua página
    Então vejo o nome e o preço em reais

  @C43 @Web
  Cenário: C43 – busco zzqetcc908781
    Dado que há a seguinte condição: catálogo web
    Quando busco zzqetcc908781
    Então vejo aviso de busca vazia

  @C44 @App
  Cenário: C44 – busco Ingrid
    Dado que há a seguinte condição: app Android conectado
    Quando busco Ingrid
    Então encontro Ingrid Running Jacket

  @C45 @App
  Cenário: C45 – busco zzqetcc908781
    Dado que há a seguinte condição: app Android conectado
    Quando busco zzqetcc908781
    Então vejo mensagem de ausência de produtos
