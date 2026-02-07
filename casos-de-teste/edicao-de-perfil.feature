Funcionalidade: Edição de perfil da pessoa usuária

Contexto:
  Dado que a pessoa usuária está autenticada no sistema
  E acessa a funcionalidade de edição de perfil

Cenário: Visualizar informações do perfil
  Então o sistema deve exibir as informações atuais do perfil da pessoa usuária

Cenário: Atualizar informações do perfil com dados válidos
  Quando altera informações do perfil com dados válidos
  E confirma a atualização
  Então o sistema deve salvar as alterações realizadas
  E exibir uma confirmação de sucesso

Cenário: Impedir atualização de perfil com dados inválidos
  Quando informa dados inválidos no perfil
  E confirma a atualização
  Então o sistema não deve permitir a atualização das informações
