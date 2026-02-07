# language: pt

Funcionalidade: Cadastro de pessoa usuária

Cenário: Realizar cadastro com dados válidos
  Dado acessa a página de cadastro
  Quando preenche todos os campos obrigatórios com dados válidos
  E confirma o cadastro
  Então o sistema deve redirecionar a pessoa usuária para fluxo de pós-cadastro