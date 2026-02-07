Funcionalidade: Cadastro de pessoa usuária

Contexto:
  Dado que a pessoa usuária acessa a página de cadastro pelo celular
  E que todos os campos do formulário de cadastro são obrigatórios
  E que todas as checkboxes de aceite são obrigatórias

Cenário: Realizar cadastro com dados válidos
  Quando preenche todos os campos obrigatórios com dados válidos
  E marca todas as checkboxes obrigatórias
  E confirma o cadastro
  Então o sistema deve redirecionar a pessoa usuária para fluxo de pós-cadastro

Cenário: Impedir confirmação de cadastro com formulário incompleto
  Quando deixa de preencher ao menos um campo obrigatório
  Ou deixa de marcar ao menos uma checkbox obrigatória
  Então não deve ser possível confirmar o cadastro

Cenário: Impedir confirmação de cadastro com e-mail inválido
  Quando preenche o campo e-mail com um valor inválido
  E preenche os demais campos obrigatórios com dados válidos
  Então não deve ser possível confirmar o cadastro

Cenário: Impedir confirmação de cadastro com e-mail já cadastrado
  Quando preenche o campo e-mail com um endereço já em uso
  E preenche os demais campos obrigatórios com dados válidos
  E confirma o cadastro
  Então o sistema deve informar que o e-mail já está em uso
  Então não deve ser possível confirmar o cadastro

Cenário: Impedir cadastro com confirmação de e-mail diferente
  Quando preenche o campo e-mail e o campo de confirmação de e-mail com valores diferentes
  E preenche os demais campos obrigatórios com dados válidos
  Então não deve ser possível confirmar o cadastro

Cenário: Indicar critérios de senha não atendidos
  Dado que a senha deve atender aos seguintes critérios mínimos:
    | critério               |
    | 8 caracteres           |
    | letra maiúscula        |
    | letra minúscula        |
    | número                 |
    | caractere especial     |
  Quando preenche o campo de senha fora dos critérios definidos
  Então o sistema deve indicar visualmente quais critérios de senha não foram atendidos

Cenário: Impedir cadastro com confirmação de senha diferente
  Quando preenche o campo de senha e o campo de confirmação de senha com valores diferentes
  E preenche os demais campos obrigatórios com dados válidos
  Então não deve ser possível confirmar o cadastro

Cenário: Acessar termos de uso durante o cadastro
  Quando solicita visualizar os termos de uso
  Então o sistema deve redirecionar a pessoa usuária para a página de termos de uso

Cenário: Acessar política de privacidade durante o cadastro
  Quando solicita visualizar a política de privacidade
  Então o sistema deve redirecionar a pessoa usuária para a página de política de privacidade

Cenário: Cancelar cadastro em andamento
  Quando interrompe o processo de cadastro por meio da navegação do sistema
  Então o sistema não deve salvar qualquer dado que tenha sido informado
  E deve redirecionar a pessoa usuária para a página de login