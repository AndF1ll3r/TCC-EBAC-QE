# language: pt
Funcionalidade: Login
  Como cliente, quero entrar na plataforma para consultar meus pedidos.

  @C21 @Web
  Cenário: C21 – informo dados válidos e abro Pedidos
    Dado que há a seguinte condição: conta ativa
    Quando informo dados válidos e abro Pedidos
    Então a seção de pedidos fica ativa

  @C22 @Web
  Cenário: C22 – informo uma senha incorreta
    Dado que há a seguinte condição: conta ativa
    Quando informo uma senha incorreta
    Então vejo erro e continuo sem sessão

  @C23 @Manual
  Cenário: C23 – informo os dados corretos
    Dado que há a seguinte condição: conta inativa de teste
    Quando informo os dados corretos
    Então o acesso é negado

  @C24 @Manual
  Cenário: C24 – erro a senha pela terceira vez
    Dado que há a seguinte condição: duas falhas seguidas na conta isolada
    Quando erro a senha pela terceira vez
    Então o login fica bloqueado

  @C25 @Manual
  Cenário: C25 – informo dados válidos
    Dado que há a seguinte condição: bloqueio iniciado há 14 min e 59 s
    Quando informo dados válidos
    Então o bloqueio continua

  @C26 @Manual
  Cenário: C26 – informo dados válidos
    Dado que há a seguinte condição: bloqueio iniciado há 15 min
    Quando informo dados válidos
    Então uma sessão é aberta

  @C27 @Manual
  Cenário: C27 – informo login e senha inválidos
    Dado que há a seguinte condição: cadastro inexistente
    Quando informo login e senha inválidos
    Então vejo mensagem de erro
