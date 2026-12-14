const {test,expect}=require('@playwright/test')
test.beforeEach(({ },info)=>{test.skip(!!process.env.LEITURA && !/^C(4[123]|52) /.test(info.title))})
class Loja{
 constructor(page){this.p=page}
 async abrir(path){const r=await this.p.goto(path,{waitUntil:'domcontentloaded'});expect(r.status()).toBe(200)}
 async entrar(senha){
  await this.abrir('/minha-conta/')
  await this.p.locator('#username').fill('user1_ebac')
  await this.p.locator('#password').fill(senha)
  await this.p.locator('[name=login]').click()
 }
 async conta(){
  await this.entrar(process.env.SHOP_PASS)
  await expect(this.p.locator('.woocommerce-MyAccount-navigation')).toBeVisible()
 }
}
test('C41 catálogo',async({page:p})=>{
 await new Loja(p).abrir('/produtos/')
 await expect(p.locator('.products .product').first()).toBeVisible()
})
test('C42 detalhe',async({page:p})=>{
 await new Loja(p).abrir('/product/ingrid-running-jacket/')
 await expect(p.locator('.product_title')).toContainText('Ingrid Running Jacket')
 await expect(p.locator('.summary .price').first()).toContainText('R$')
})
test('C43 busca vazia',async({page:p})=>{
 await new Loja(p).abrir('/?s=zzqetcc908781&post_type=product')
 await expect(p.locator('body')).toContainText(/nenhum produto|no products|nada encontrado/i)
})
test('C52 visitante',async({page:p})=>{
 await new Loja(p).abrir('/minha-conta/')
 await expect(p.locator('#username')).toBeVisible()
 await expect(p.locator('.woocommerce-MyAccount-navigation')).toHaveCount(0)
})
for(const [id,q] of [['C11',1],['C12',10],['C13',11]]){
 test(id+' carrinho '+q,async({page:p})=>{
  await new Loja(p).abrir('/product/ingrid-running-jacket/')
  for(const s of await p.locator('.variations select').all()){
   await s.selectOption({index:1},{force:true})
  }
  const input=p.locator('form.cart input.qty').first()
  await input.fill(String(q))
  await p.locator('.single_add_to_cart_button').first().click()
  if(q===11){
   const aviso=await p.locator(".woocommerce-message").first().textContent({timeout:2000}).catch(()=>null); if(aviso)console.log(aviso.trim())
   await expect(p.locator('.woocommerce-error').first().or(p.locator('input.qty:invalid').first()).first()).toBeVisible()
   await new Loja(p).abrir('/carrinho/')
   await expect(p.locator('.cart_item')).toHaveCount(0)
  }else{
   await expect(p.locator('.woocommerce-message').first()).toBeVisible()
   await new Loja(p).abrir('/carrinho/')
   await expect(p.locator('.cart_item .qty').first()).toHaveValue(String(q))
  }
 })
}
for(const [id,slug,marker] of [['C21','orders','orders'],['C51','','dashboard'],['C71','edit-address','edit-address'],['C81','edit-account','edit-account']]){
 test(id+' '+marker,async({page:p})=>{
  const loja=new Loja(p)
  await loja.conta()
  if(slug)await loja.abrir('/minha-conta/'+slug+'/')
  await expect(p.locator('.is-active.woocommerce-MyAccount-navigation-link--'+marker)).toBeVisible()
  await expect(p.locator('.woocommerce-MyAccount-content')).toBeVisible()
 })
}
test('C22 senha incorreta',async({page:p})=>{
 await new Loja(p).entrar('exemplo-invalido-qe')
 await expect(p.locator('.woocommerce-error').first()).toBeVisible()
 await expect(p.locator('.woocommerce-MyAccount-navigation')).toHaveCount(0)
})
