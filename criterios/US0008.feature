# language: pt
Funcionalidade: Detalhes da conta
  Como cliente, quero editar meus dados para manter meu perfil atualizado.

  @C81 @Web
  Cenário: C81 – abro Detalhes da conta
    Dado que há a seguinte condição: sessão ativa
    Quando abro Detalhes da conta
    Então a seção de edição fica ativa

  @C82 @Manual
  Cenário: C82 – salvo o nome de exibição Ana e reabro
    Dado que há a seguinte condição: perfil de teste
    Quando salvo o nome de exibição Ana e reabro
    Então vejo Ana no campo

  @C83 @Manual
  Cenário: C83 – salvo o e-mail ana@
    Dado que há a seguinte condição: perfil válido
    Quando salvo o e-mail ana@
    Então vejo erro e o e-mail anterior é mantido

  @C84 @Manual
  Cenário: C84 – apago o nome e salvo
    Dado que há a seguinte condição: nome obrigatório
    Quando apago o nome e salvo
    Então o sistema solicita o preenchimento
