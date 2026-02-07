# language: pt

Funcionalidade: Cadastro de pessoa usuária

@ignore @skip
Cenário: Realizar cadastro com dados válidos
  Dado que a pessoa usuária acessa a página de cadastro
  Quando preenche todos os campos obrigatórios com dados válidos
  E confirma o cadastro
  Então o sistema deve redirecionar a pessoa usuária para fluxo de pós-cadastro

Cenário: Impedir confirmação de cadastro com formulário incompleto
  Dado que a pessoa usuária acessa a página de cadastro
  Quando deixa de preencher ao menos um campo obrigatório
  Então não deve ser possível confirmar o cadastro

Cenário: Impedir confirmação de cadastro com e-mail inválido
  Dado que a pessoa usuária acessa a página de cadastro
  Quando preenche o campo e-mail com um valor inválido
  Então não deve ser possível confirmar o cadastro

Cenário: Impedir cadastro com confirmação de e-mail diferente
  Dado que a pessoa usuária acessa a página de cadastro
  Quando preenche o campo e-mail e o campo de confirmação de e-mail com valores diferentes
  Então não deve ser possível confirmar o cadastro

Cenário: Indicar critérios de senha não atendidos
  Dado que a pessoa usuária acessa a página de cadastro
  Quando preenche o campo de senha fora dos critérios definidos
  Então o sistema deve indicar visualmente quais critérios de senha não foram atendidos

Cenário: Impedir cadastro com confirmação de senha diferente
  Dado que a pessoa usuária acessa a página de cadastro
  Quando preenche o campo de senha e o campo de confirmação de senha com valores diferentes
  Então não deve ser possível confirmar o cadastro

Cenário: Acessar termos de uso durante o cadastro
  Dado que a pessoa usuária acessa a página de cadastro
  Quando solicita visualizar os termos de uso
  Então o sistema deve redirecionar a pessoa usuária para a página de termos de uso

Cenário: Acessar política de privacidade durante o cadastro
  Dado que a pessoa usuária acessa a página de cadastro
  Quando solicita visualizar a política de privacidade
  Então o sistema deve redirecionar a pessoa usuária para a página de política de privacidade

Cenário: Cancelar cadastro em andamento
  Dado que a pessoa usuária acessa a página de cadastro
  Quando interrompe o processo de cadastro por meio da navegação do sistema
  Então deve redirecionar a pessoa usuária para a página de login
