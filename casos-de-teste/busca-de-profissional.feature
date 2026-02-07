Funcionalidade: Busca de profissional de saúde

Contexto:
  Dado que a pessoa usuária está autenticada no sistema

Cenário: Acessar funcionalidade de busca de profissional
  Quando acessa a funcionalidade de busca de profissionais
  Então o sistema deve exibir a lista de profissionais disponíveis

Cenário: Buscar profissional utilizando critérios válidos
  Quando informa critérios de busca válidos
  Então o sistema deve exibir profissionais compatíveis com os critérios informados

Cenário: Visualizar detalhes de um profissional
  Dado que a lista de profissionais é exibida
  Quando seleciona um profissional
  Então o sistema deve exibir os detalhes do profissional selecionado

Cenário: Iniciar contato com profissional de saúde
  Dado que a pessoa usuária está na página de detalhes do profissional
  Quando opta por contatar o profissional
  Então o sistema deve iniciar o fluxo de contato com o profissional