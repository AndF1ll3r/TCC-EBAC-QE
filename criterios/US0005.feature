# language: pt
Funcionalidade: Painel Minha Conta
  Como cliente, quero acessar o painel para gerenciar meu cadastro.

  @C51 @Web
  Cenário: C51 – abro Minha Conta
    Dado que há a seguinte condição: sessão válida
    Quando abro Minha Conta
    Então vejo o painel ativo

  @C52 @Web
  Cenário: C52 – abro Minha Conta
    Dado que há a seguinte condição: visitante sem sessão
    Quando abro Minha Conta
    Então vejo o formulário de acesso sem painel privado

  @C53 @Manual
  Cenário: C53 – seleciono Pedidos
    Dado que há a seguinte condição: painel aberto
    Quando seleciono Pedidos
    Então vejo os meus pedidos

  @C54 @Manual
  Cenário: C54 – saio e recarrego o painel
    Dado que há a seguinte condição: painel aberto
    Quando saio e recarrego o painel
    Então o sistema exige novo login
