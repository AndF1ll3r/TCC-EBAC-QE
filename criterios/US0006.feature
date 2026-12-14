# language: pt
Funcionalidade: Meus pedidos
  Como cliente, quero acompanhar pedidos para conferir minhas compras.

  @C61 @Manual
  Cenário: C61 – abro a lista
    Dado que há a seguinte condição: conta com dois pedidos conhecidos
    Quando abro a lista
    Então vejo os dois números e seus estados corretos

  @C62 @Manual
  Cenário: C62 – abro a lista
    Dado que há a seguinte condição: conta sem compras
    Quando abro a lista
    Então vejo aviso de lista vazia

  @C63 @Manual
  Cenário: C63 – abro o detalhe
    Dado que há a seguinte condição: pedido de dois itens
    Quando abro o detalhe
    Então itens e total conferem com a compra

  @C64 @Manual
  Cenário: C64 – reabro o detalhe salvo
    Dado que há a seguinte condição: sessão encerrada
    Quando reabro o detalhe salvo
    Então a loja solicita login sem exibir o pedido
