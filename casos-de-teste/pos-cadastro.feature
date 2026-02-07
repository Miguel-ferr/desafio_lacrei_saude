Funcionalidade: Pós-cadastro da pessoa usuária

Contexto:
  Dado que a pessoa usuária concluiu o cadastro com sucesso
  E está autenticada no sistema

Cenário: Exibir tela de pós-cadastro após criação de conta
  Quando o cadastro é finalizado
  Então o sistema deve redirecionar a pessoa usuária para a tela de pós-cadastro

Cenário: Direcionar pessoa usuária para busca de profissional
  Dado que a pessoa usuária está na tela de pós-cadastro
  Quando opta por iniciar a busca por um profissional de saúde
  Então o sistema deve redirecionar para a funcionalidade de busca de profissionais