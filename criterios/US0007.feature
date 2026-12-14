# language: pt
Funcionalidade: Endereços
  Como cliente, quero manter meus endereços para receber as compras.

  @C71 @Web
  Cenário: C71 – abro Endereços
    Dado que há a seguinte condição: sessão ativa
    Quando abro Endereços
    Então a seção de endereços fica ativa

  @C72 @Manual
  Cenário: C72 – salvo e reabro a edição
    Dado que há a seguinte condição: endereço de teste válido
    Quando salvo e reabro a edição
    Então o novo endereço persiste

  @C73 @Manual
  Cenário: C73 – salvo CEP com sete dígitos
    Dado que há a seguinte condição: país Brasil
    Quando salvo CEP com sete dígitos
    Então vejo erro de CEP

  @C74 @Manual
  Cenário: C74 – apago a rua e salvo
    Dado que há a seguinte condição: rua obrigatória
    Quando apago a rua e salvo
    Então vejo erro e o endereço anterior é preservado
