import http from 'k6/http'
import {check,sleep} from 'k6'
import {Counter} from 'k6/metrics'
const base='http://localhost'
const falhas=new Counter('login_falhou')
export const options={
 scenarios:{loja:{executor:'ramping-vus',stages:[{duration:'20s',target:20},{duration:'100s',target:20}],
 startVUs:0,gracefulRampDown:'0s',gracefulStop:'5s'}},noCookiesReset:true,
 thresholds:{checks:['rate==1'],login_falhou:['count==0'],
 ...Object.fromEntries(['catalogo','produto'].flatMap(rota=>[
 ['http_req_duration{rota:'+rota+'}',['p(95)<500']],
 ['http_req_failed{rota:'+rota+'}',['rate<0.01']],
 ['http_reqs{rota:'+rota+'}',['count>0']]]))}
}
export default function(){
 if(__ITER===0){
  if(!__ENV.SHOP_PASS) throw Error('Configure SHOP_PASS')
  const url=base+'/minha-conta/'
  const nonce=http.get(url).html().find('#woocommerce-login-nonce').attr('value')
  const resp=nonce && http.post(url,{username:'user'+((__VU-1)%5+1)+'_ebac',password:__ENV.SHOP_PASS,'woocommerce-login-nonce':nonce,login:'Login'})
  falhas.add(resp && resp.body.includes('customer-logout')?0:1)
 }
 for(const [rota,path,marker] of [['catalogo','/produtos/','woocommerce-result-count'],['produto','/product/ingrid-running-jacket/','product_title']]){
  const res=http.get(base+path,{tags:{rota},timeout:'10s'})
  check(res,{[rota+' 200 e conteúdo']:r=>r.status===200 && r.body.includes(marker)})
  sleep(1)
 }
}
