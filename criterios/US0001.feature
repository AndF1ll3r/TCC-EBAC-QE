# language: pt
Funcionalidade: Carrinho
  Como cliente, quero reunir produtos no carrinho para comprá-los juntos.

  @C11 @Web
  Cenário: C11 – adiciono uma unidade da jaqueta Ingrid
    Dado que há a seguinte condição: estoque disponível
    Quando adiciono uma unidade da jaqueta Ingrid
    Então o carrinho exibe uma unidade

  @C12 @Web
  Cenário: C12 – adiciono 10 unidades da mesma variação de até R$ 90
    Dado que há a seguinte condição: carrinho vazio
    Quando adiciono 10 unidades da mesma variação de até R$ 90
    Então a quantidade é 10

  @C13 @Web
  Cenário: C13 – tento incluir 11 unidades de até R$ 90
    Dado que há a seguinte condição: carrinho vazio
    Quando tento incluir 11 unidades de até R$ 90
    Então recebo um aviso e o carrinho fica vazio

  @C14 @Manual
  Cenário: C14 – consulto os benefícios
    Dado que há a seguinte condição: subtotal de R$ 199,99
    Quando consulto os benefícios
    Então não recebo cupom

  @C15 @Manual
  Cenário: C15 – consulto os benefícios
    Dado que há a seguinte condição: subtotal de R$ 200,00
    Quando consulto os benefícios
    Então recebo cupom de 10%

  @C16 @Manual
  Cenário: C16 – consulto os benefícios
    Dado que há a seguinte condição: subtotal de R$ 600,00
    Quando consulto os benefícios
    Então recebo cupom de 10%

  @C17 @Manual
  Cenário: C17 – consulto os benefícios
    Dado que há a seguinte condição: subtotal de R$ 600,01
    Quando consulto os benefícios
    Então recebo cupom de 15%

  @C18 @Manual
  Cenário: C18 – incluo R$ 90,00
    Dado que há a seguinte condição: subtotal de R$ 900,00
    Quando incluo R$ 90,00
    Então o total chega a R$ 990,00 com direito a cupom de 15%

  @C19 @Manual
  Cenário: C19 – incluo R$ 0,01
    Dado que há a seguinte condição: subtotal de R$ 990,00
    Quando incluo R$ 0,01
    Então o total permanece em R$ 990,00
