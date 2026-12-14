const {test}=require('node:test')
const assert=require('node:assert/strict')
const request=require('supertest')('http://localhost')
const ajv=new (require('ajv'))()
const url='/wp-json/wc/v3/coupons'
const schema={type:'object',required:['id','code','amount','discount_type','description'],properties:{
 id:{type:'integer',minimum:1},code:{type:'string',minLength:1},amount:{type:'string',pattern:'^[0-9]+([.][0-9]+)?$'},discount_type:{type:'string'},description:{type:'string'}
}}
const error={type:'object',required:['code','message'],properties:{code:{type:'string'},message:{type:'string'}}}
function auth(req){return req.auth('admin_ebac',process.env.API_PASS).expect('Content-Type',/json/)}
function valid(s,data){assert.ok(ajv.validate(s,data),ajv.errorsText())}
function body(){return {code:'tcc'+crypto.randomUUID().slice(0,10),amount:'10.00',discount_type:'fixed_product',description:'Teste de contrato'}}
async function criar(t,data){
 const r=await auth(request.post(url).send(data))
 if(r.status===201 && Number.isInteger(r.body.id)) t.after(async()=>{await auth(request.delete(url+'/'+r.body.id+'?force=true')).expect(200)})
 console.log('POST',Object.keys(data),r.status,r.body.id||r.body.code)
 return r
}
test('C31 listar',async()=>{
 const r=await auth(request.get(url)).expect(200)
 valid({type:'array',items:schema},r.body)
 console.log('GET 200 registros',r.body.length)
})
test('C32 cadastrar',async t=>{
 const data=body(),r=await criar(t,data)
 assert.equal(r.status,201)
 valid(schema,r.body)
 for(const k in data)assert.equal(r.body[k],data[k])
})
test('C33 consultar por ID',async t=>{
 const a=await criar(t,body())
 assert.equal(a.status,201)
 const r=await auth(request.get(url+'/'+a.body.id)).expect(200)
 valid(schema,r.body)
 assert.equal(r.body.id,a.body.id)
 assert.equal(r.body.code,a.body.code)
})
test('C34 duplicado',async t=>{
 const data=body()
 assert.equal((await criar(t,data)).status,201)
 const r=await criar(t,data)
 assert.ok([400,409,422].includes(r.status))
 valid(error,r.body)
})
for(const key of Object.keys(body()))test('C35 sem '+key,async t=>{
 const data=body()
 delete data[key]
 const r=await criar(t,data)
 assert.ok([400,422].includes(r.status),'Resposta '+r.status)
 valid(error,r.body)
})
