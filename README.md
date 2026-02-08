# Desafio Técnico QA - Lacrei Saúde

Este repositório contém os artefatos de **qualidade de software** produzidos para o **Desafio Técnico de QA da plataforma Lacrei Saúde**, contemplando testes funcionais, automação, acessibilidade, desempenho, responsividade e gestão de bugs, conforme escopo proposto.

Os testes foram realizados utilizando o ambiente de *staging* disponibilizado.

Ambiente testado:  
https://paciente-staging.lacreisaude.com.br/

---

## 1. Objetivo

Garantir a qualidade dos principais fluxos da plataforma Lacrei Saúde por meio da definição, execução e documentação de testes, validando:

- O comportamento funcional dos fluxos do sistema
- A experiência de uso em dispositivos móveis
- A acessibilidade para diferentes perfis de usuários
- O desempenho e estabilidade do sistema
- A confiabilidade dos fluxos automatizados integrados ao CI/CD

---

## 2. Configuração do Ambiente de Testes

### 2.1 Pré-requisitos

- Node.js (versão LTS)
- Git
- Navegador Google Chrome
- Acesso à internet para o ambiente de *staging*

### 2.2 Instalação do Projeto

```bash
git clone https://github.com/seu-usuario/desafio-lacrei-saude.git
cd desafio-lacrei-saude
npm install
```

Após a instalação, todas as dependências necessárias para execução dos testes estarão disponíveis.

---

## 3. Execução dos Testes

### 3.1 Testes Manuais

Os testes manuais foram definidos utilizando Gherkin (BDD), com foco nos fluxos críticos da aplicação em ambiente mobile.

A execução foi realizada diretamente no ambiente de staging, com registro de evidências e defeitos encontrados.

Fluxos testados:

- Cadastro da pessoa usuária
- Pós-cadastro
- Busca de profissionais de saúde
- Edição de perfil
- Recuperação de senha

Casos de teste: `/casos-de-teste`

Registro de execução: `/documentos/execucao-de-testes.md`

### 3.2 Testes Automatizados

A automação foi implementada utilizando Cypress + Cucumber, cobrindo o fluxo de cadastro da pessoa usuária.

Execução local (modo interativo):
```bash
npx cypress open
```

Execução local (modo headless):
```bash
npx cypress run
```

Estrutura da automação:

Cenários BDD: `/cypress/e2e`

Step definitions: `/cypress/support/step_definitions`

Configuração do Cypress: `/cypress.config.js`

### 3.3 Execução via CI/CD

Os testes automatizados são executados automaticamente por meio do GitHub Actions, configurado para rodar a cada commit e armazenar os relatórios no GitHub.

Comportamento em caso de falha:

- O pipeline é interrompido
- A aprovação do PR é bloqueada
- Logs e relatórios ficam disponíveis para análise

Cenários afetados podem ser:

- Corrigidos no código
- Temporariamente marcados como `pending`

Esse processo garante que falhas conhecidas não comprometam a estabilidade do pipeline

### 3.4 Testes de Desempenho

Foi definido um cenário de teste de desempenho com foco em:

- **Tempo de resposta** das operações críticas (cadastro e busca de profissionais)
- **Estabilidade sob carga**, considerando acessos simultâneos

Ferramenta utilizada:
- Lighthouse

Registro de execução: `/documentos/teste-de-desempenho.md`

### 3.5 Testes de Acessibilidade

Foram realizadas validações relacionadas a:

- Navegação via teclado
- Contraste e legibilidade
- Compatibilidade com leitores de tela
- Nota mínima de acessibilidade no Lighthouse

Ferramentas utilizadas:
- Lighthouse
- DevTools
- NVDA (validação manual)

Registro de execução: `/documentos/teste-de-acessibilidade.md`

### 3.6 Testes de Responsividade

Foram validados cenários considerando:

- Mobile (até 600px)
- Desktop (acima de 1024px)

Aspectos avaliados:
- Layout
- Usabilidade
- Comportamento funcional

Registro de execução: `/documentos/teste-de-responsividade.md`

---

## 4. Organização da Documentação

A documentação do projeto está organizada da seguinte forma:

Casos de teste (Gherkin): `/casos-de-teste`

Execução dos testes: `/documentos/execucao-de-testes.md`

Teste de desempenho: `/documentos/teste-de-desempenho.md`

Teste de acessibilidade: `/documentos/teste-de-acessibilidade.md`

Teste de responsividade: `/documentos/teste-de-responsividade.md`

Registro de bugs: `/bugs/bugs.md`

Evidências: `/documentos/evidencias`

Essa organização garante rastreabilidade entre testes, evidências e defeitos encontrados.

---

## 5. Checklist de Segurança Aplicado

Durante a execução dos testes, foram realizadas validações básicas de segurança, dentro do escopo do desafio:

- Verificação de acesso não autenticado a funcionalidades restritas
- Análise de mensagens de erro, evitando exposição de dados sensíveis
- Conferência visual de dados sensíveis exibidos em tela
- Inspeção exploratória de requisições via DevTools
- Validação de comportamento da aplicação em tentativas inválidas de autenticação

---

## 6. Gestão de Bugs

Os defeitos identificados durante a execução dos testes foram documentados nas Issues do Github de forma estruturada, garantindo rastreabilidade e clareza na comunicação. Cada bug registrado contém:

- Descrição objetiva do problema
- Passos detalhados para reprodução
- Classificação de impacto e severidade
- Evidências
- Vinculação com os casos de teste afetados

Resumo dos bugs encontrados: `/bugs/bugs.md`

---

## 7. Escopo e Limitações

- Os testes foram executados no ambiente de *staging*
- O fluxo de cadastro apresentou instabilidade no backend, impactando:
  - Execução de testes
  - Automação completa do fluxo
- Parte dos cenários automatizados foi marcada como `pending` devido a defeitos conhecidos

---

## 8. Considerações Finais

Este projeto foi estruturado para refletir a rotina de um time de QA, priorizando:

- Organização dos artefatos
- Clareza na documentação
- Rastreabilidade entre testes, bugs e evidências
- Adoção de boas práticas de automação e CI/CD

Todo o conteúdo foi desenvolvido conforme o escopo e os critérios de aceite definidos no desafio técnico.

---
