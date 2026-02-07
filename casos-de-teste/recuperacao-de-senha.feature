Funcionalidade: Recuperação de senha

Cenário: Acessar funcionalidade de recuperação de senha
  Dado que a pessoa usuária acessa a página de login
  Quando solicita recuperar a senha
  Então o sistema deve redirecionar para a funcionalidade de recuperação de senha

Cenário: Solicitar recuperação de senha com e-mail cadastrado
  Dado que a pessoa usuária possui um e-mail cadastrado no sistema
  Quando informa um e-mail cadastrado
  E confirma a recuperação de senha
  Então o sistema deve enviar um link de recuperação para o e-mail informado

Cenário: Impedir recuperação de senha com e-mail não cadastrado
  Quando informa um e-mail que não está cadastrado
  E confirma a recuperação de senha
  Então o sistema deve exibir uma mensagem informando que houve um erro