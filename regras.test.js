// Oráculo auxiliar. Estes testes não exercitam o código da loja.
const {test}=require('node:test')
const assert=require('node:assert/strict')
function beneficio(q,centavos){
 if(q>10 || centavos>99000)return 'recusar'
 return centavos>60000?15:centavos>=20000?10:0
}
for(const [id,q,total,esperado] of [
 ['C12',10,50000,10],['C13',11,55000,'recusar'],['C14',1,19999,0],
 ['C15',1,20000,10],['C16',1,60000,10],['C17',1,60001,15],
 ['C18',2,99000,15],['C19',3,99001,'recusar']
])test(id,()=>assert.equal(beneficio(q,total),esperado))
function bloqueado(erros,segundos){return erros>=3 && segundos<900}
for(const [id,n,s,b] of [['C24a',2,0,false],['C24b',3,0,true],['C25',3,899,true],['C26',3,900,false]])
 test(id,()=>assert.equal(bloqueado(n,s),b))
