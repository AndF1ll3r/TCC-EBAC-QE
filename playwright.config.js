module.exports={
 testDir:'UI',workers:1,timeout:40000,
 reporter:[['list'],['html',{open:'never',outputFolder:'evidencias/'+(process.env.LEITURA?'publica':'web')+''}],['junit',{outputFile:'evidencias/'+(process.env.LEITURA?'publica':'web')+'.xml'}]],
 use:{ignoreHTTPSErrors:!!process.env.LEITURA,baseURL:process.env.LEITURA?'https://lojaebac.ebaconline.art.br':'http://localhost',screenshot:'on',launchOptions:process.env.CHROME?{executablePath:process.env.CHROME}:{}}
}
