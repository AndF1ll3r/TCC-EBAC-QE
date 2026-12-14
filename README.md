# TCC-EBAC-QE

Projeto de qualidade da EBAC Shop. O trabalho acadêmico descreve as premissas, o mapa, os critérios e a análise. A matriz.csv usa UTF-8 e separador de ponto e vírgula. Os arquivos .feature documentam as condições de aceite. Os testes são identificados pelos mesmos códigos, sem depender de um executor Cucumber.

## Reprodução local

Use Linux, Node.js 24, Docker Compose v2 e uma porta 80 livre. Use somente a base descartável de aula. As imagens fornecidas têm componentes antigos e dados de demonstração. A porta fica restrita ao computador local. Não configure serviço público. Faça uma cópia das evidências antes de executar novamente.

~~~bash
npm ci
npx playwright install --with-deps chromium
docker compose up -d
curl --retry 25 --retry-all-errors --retry-delay 4 -fsS http://localhost/produtos/ -o /dev/null
read -rsp 'Senha da massa do enunciado: ' SHOP_PASS
export SHOP_PASS
read -rsp 'Senha da US003: ' API_PASS
export API_PASS
npm test
npm run web
npm run api
~~~

O teste de modelo é independente da loja. Para gerar o TAP do modelo, execute
`node --test --test-reporter=tap regras.test.js > evidencias/regras.tap`.
Os comandos web e API são independentes. Execute ambos mesmo se o primeiro retornar erro. O caso C22 usa uma única senha inválida em conta de laboratório. As validações de tempo C24 a C26 precisam de relógio controlado ou cronometragem em uma conta isolada. A API cria códigos exclusivos e tenta remover somente o que criou. O arquivo compose usa as imagens completas da aula. Na execução documentada, a cópia local foi compactada para caber no disco, sem uploads do WordPress e com log binário do MySQL desligado.

### Leitura pública opcional

O relatório publica contém apenas C41, C42, C43 e C52. No ambiente da execução original, o Chromium não reconheceu a cadeia de certificados. O modo LEITURA ignora erros de TLS e bloqueia os casos de escrita e autenticação. Use apenas para conferência de conteúdo público, sem credenciais.

~~~bash
LEITURA=1 npx playwright test -g 'C(4[123]|52) '
~~~

### Desempenho

Com a loja local pronta e SHOP_PASS exportada, sem outras suítes concorrentes, use k6 0.54.0. A duração planejada é de 120 s com até 5 s para terminar iterações. O script liga-se somente a localhost. Cada usuário virtual inicia uma sessão e repete catálogo e detalhe. A métrica login_falhou deve ficar em zero. As métricas por rota excluem o login.

~~~bash
k6 run --quiet --no-usage-report --summary-export=evidencias/k6.json performance/loja.js >evidencias/k6.txt 2>&1
docker compose down
unset SHOP_PASS API_PASS
~~~

### Android

Use o [APK da EBAC](https://github.com/EBAC-QE/testes-mobile-ebac-shop/tree/main/app/android). Instale em aparelho Android de teste com depuração autorizada. Vincule o app à loja de homologação com Ingrid Running Jacket publicada. Deixe a tela principal aberta. Aponte APP_ID para o pacote instalado se diferente de com.woocommerce.android. Use Python 3.11+, Android SDK, JDK 17, Appium 2 e UiAutomator2 compatível. Com um aparelho listado por adb devices, inicie o servidor em um terminal e rode os testes em outro.

~~~bash
npm install -g appium@2
appium driver install uiautomator2@4
appium --address 127.0.0.1
~~~

~~~bash
python -m pip install -r Mobile/requirements.txt
python -m pytest Mobile --junitxml=evidencias/mobile.xml
~~~

O aplicativo exige preparação de sessão. Conferir os seletores no dispositivo antes de usar em regressão. A verificação de sintaxe não comprova o fluxo.

## Relatórios e CI

No pacote local, abra evidencias/web/index.html ou evidencias/publica/index.html com a pasta data ao lado. Use api.tap para ver o campo omitido e o status retornado, regras.tap para o modelo e k6.json para as métricas. Os relatórios são excluídos do Git por padrão. Execuções com divergências devem encerrar com código diferente de zero.

O fluxo gera senhas temporárias para duas contas na cópia descartável do runner e mascara os valores no log. O workflow valida o modelo e a sintaxe em pull requests. Em push e acionamento manual executa também UI e API com serviços locais. Confira o artefato resultados por 14 dias. Android e k6 têm execução separada.

## Exercícios analisados

- [BDD de login](https://github.com/AndF1ll3r/ecommerce-bdd-tests/blob/main/login.feature)
- [CI da loja](https://github.com/AndF1ll3r/ecommerce-store-cypress-e2e/blob/main/.github/workflows/cypress-ci.yml)
- [Page Object mobile](https://github.com/AndF1ll3r/testes-mobile-automacao-appium/blob/main/test/pageobjects/login.page.js)
- [Métricas de performance](https://github.com/AndF1ll3r/ebac-performance-k6)

## Entrega acadêmica

- [Trabalho em PDF](TCC-EBAC-QE.pdf) e [versão editável](TCC-EBAC-QE.docx)
- [Matriz com o resultado de cada caso](relatorios/execucao.csv)
- [Evidência do carrinho](relatorios/C13.png) e [contrato de cupons](relatorios/api.tap)
- [Resumo k6](relatorios/k6.txt) e [métricas em JSON](relatorios/k6.json)

Em 14/12/2026, a execução local registrou 11 aprovações em 12 verificações web e 5 em 8 verificações de API. O carrinho confirmou 11 unidades. Três cadastros de cupom incompletos retornaram 201. O k6 concluiu 974 verificações de conteúdo e ultrapassou a meta proposta de p95 nas duas rotas. O modelo de regras é auxiliar. O pytest coletou os dois casos Android sem executá-los em dispositivo.

Os relatórios históricos em relatorios vêm da execução local. A pasta evidencias recebe novos resultados e o pacote ZIP inclui os relatórios HTML completos. As diferenças entre o runner e o ambiente local estão descritas no trabalho.

[Execução 49226765773](https://github.com/AndF1ll3r/TCC-EBAC-QE/actions/runs/49226765773) reproduziu as quatro divergências locais. O pacote de revisão inclui a cópia do artefato na pasta evidencias/actions-49226765773.
