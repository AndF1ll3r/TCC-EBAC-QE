# language: pt
Funcionalidade: API de cupons
  Como administrador, quero cadastrar e consultar cupons para gerenciar descontos.

  @C31 @API
  Cenário: C31 – faço GET na coleção
    Dado que há a seguinte condição: autenticação administrativa
    Quando faço GET na coleção
    Então recebo 200 e lista conforme o contrato

  @C32 @API
  Cenário: C32 – envio POST com os quatro campos
    Dado que há a seguinte condição: código inédito
    Quando envio POST com os quatro campos
    Então recebo 201 e os valores enviados

  @C33 @API
  Cenário: C33 – faço GET pelo ID
    Dado que há a seguinte condição: cupom criado
    Quando faço GET pelo ID
    Então recebo 200 com o mesmo ID e código

  @C34 @API
  Cenário: C34 – repito o POST
    Dado que há a seguinte condição: código existente
    Quando repito o POST
    Então recebo erro de conflito ou validação

  @C35 @API
  Cenário: C35 – omito um campo obrigatório por vez
    Dado que há a seguinte condição: corpo válido
    Quando omito um campo obrigatório por vez
    Então recebo erro de validação em cada envio
