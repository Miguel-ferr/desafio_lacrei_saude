# Execução dos Testes Manuais — Versão Mobile

Este documento registra a execução dos testes funcionais manuais realizados na plataforma Lacrei Saúde, com base nos casos de teste definidos em Gherkin, localizados em `casos-de-teste/`, atendendo aos critérios do desafio técnico.

---

## Informações Gerais

- **Projeto:** Lacrei Saúde — Desafio Técnico QA  
- **Ambiente:** Staging  
- **Plataforma:** Web (Mobile ≤ 600px)  
- **Navegador:** Google Chrome (DevTools – modo mobile)  
- **Perfil testado:** Pessoa usuária paciente  
- **Responsável pela execução:** Miguel Ferreira Costa  
- **Data da execução:** 04/02/2026 

---

## Legenda de Status

- **PASSOU** – Caso de teste executado com sucesso  
- **FALHOU** – Caso de teste executado com falha  
- **BLOQUEADO** – Caso de teste não pôde ser executado devido a dependência ou defeito  

---

## 1. Cadastro da pessoa usuária

Arquivo: `cadastro.feature`

| ID | Cenário | Resultado Esperado | Status | Evidência | Observações |
|----|--------|-------------------|--------|-----------|-------------|
| CT-01 | Realizar cadastro com dados válidos | Confirmar o cadastro e redirecionar a pessoa usuária para o fluxo de pós-cadastro | **FALHOU** | [print - mensagem de erro no cadastro](evidencias/CT-01-erro-ao-completar-cadastro.png) | BUG-001 – Erro ao finalizar cadastro |
| CT-02 | Impedir confirmação de cadastro com formulário incompleto | Não permitir confirmação do cadastro | **PASSOU** | [print - botão inativo](evidencias/CT-02-sucesso-impedir-cadastro-formulario-incompleto.png) | - |
| CT-03 | Impedir confirmação de cadastro com e-mail inválido | Não permitir confirmação do cadastro | **PASSOU** | [print - e-mail invalido inserido](evidencias/CT-03-email-invalido.png)<br>[print - botão inativo](evidencias/CT-03-sucesso-impedir-cadastro-email-invalido.png) | - |
| CT-04 | Impedir confirmação de cadastro com e-mail já cadastrado | Informar que o e-mail já está em uso e impedir confirmação | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-05 | Impedir confirmação de cadastro com e-mail diferente | Não permitir confirmação do cadastro | **PASSOU** | [print - e-mail diferente](evidencias/CT-05-email-diferente.png)<br>[print - botao inativo](evidencias/CT-05-sucesso-impedir-cadastro-email-diferente.png) | - |
| CT-06 | Indicar critérios de senha não atendidos | Indicar visualmente os critérios de senha não atendidos | **PASSOU** | [print - indicação dos critérios de senha](evidencias/CT-06-sucesso-criterios-de-senha-indicados.png) | - |
| CT-07 | Impedir cadastro com confirmação de senha diferente | Não permitir confirmação do cadastro | **PASSOU** | [print - senha e confirmação diferentes, botão inativo](evidencias/CT-07-sucesso-impedir-cadastro-senha-diferente.png) | - |
| CT-08 | Acessar termos de uso durante o cadastro | Redirecionar para a página de termos de uso | **PASSOU** | [print - página de termos de uso](evidencias/CT-08-sucesso-pagina-de-termos-de-uso.png) | - |
| CT-09 | Acessar política de privacidade durante o cadastro | Redirecionar para a página de política de privacidade | **PASSOU** | [print - página de política de privacidade](evidencias/CT-09-sucesso-pagina-de-politica-de-privacidade.png) | - |
| CT-10 | Cancelar cadastro em andamento | Não salvar dados informados e redirecionar para login | **PASSOU** | [print - pagina de login](evidencias/CT-10-sucesso-pagina-de-login.png) | - |

---

## 2. Pós-cadastro da pessoa usuária

Arquivo: `pos-cadastro.feature`

| ID | Cenário | Resultado Esperado | Status | Evidência | Observações |
|----|--------|-------------------|--------|-----------|-------------|
| CT-11 | Exibir tela de pós-cadastro após criação de conta | Exibir tela de pós-cadastro | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-12 | Direcionar pessoa usuária para busca de profissional | Redirecionar para funcionalidade de busca de profissionais | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |

---

## 3. Busca de profissional de saúde

Arquivo: `busca-de-profissional.feature`

| ID | Cenário | Resultado Esperado | Status | Evidência | Observações |
|----|--------|-------------------|--------|-----------|-------------|
| CT-13 | Acessar funcionalidade de busca de profissional | Exibir lista de profissionais disponíveis | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-14 | Buscar profissional utilizando critérios válidos | Exibir profissionais compatíveis com os critérios informados | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-15 | Visualizar detalhes de um profissional | Exibir detalhes do profissional selecionado | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-16 | Iniciar contato com profissional de saúde | Iniciar fluxo de contato com o profissional | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |

---

## 4. Edição de perfil da pessoa usuária

Arquivo: `edicao-de-perfil.feature`

| ID | Cenário | Resultado Esperado | Status | Evidência | Observações |
|----|--------|-------------------|--------|-----------|-------------|
| CT-17 | Visualizar informações do perfil | Exibir informações atuais do perfil | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-18 | Atualizar informações do perfil com dados válidos | Salvar alterações e exibir confirmação de sucesso | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-19 | Impedir atualização de perfil com dados inválidos | Não permitir atualização das informações | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |

---

## 5. Recuperação de senha

Arquivo: `recuperacao-de-senha.feature`

| ID | Cenário | Resultado Esperado | Status | Evidência | Observações |
|----|--------|-------------------|--------|-----------|-------------|
| CT-20 | Acessar funcionalidade de recuperação de senha | Redirecionar para a funcionalidade de recuperação de senha | **PASSOU** | [print - pagina de recuperação de se senha](evidencias/CT-20-sucesso-acessar-recuperacao-de-senha.png) | - |
| CT-21 | Solicitar recuperação de senha com e-mail cadastrado | Enviar link de recuperação para o e-mail informado | **BLOQUEADO** | — | Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |
| CT-22 | Impedir recuperação de senha com e-mail não cadastrado | Exibir mensagem de erro | **PASSOU** | [print - mensagem de erro](evidencias/CT-22-sucesso-mensagem-de-erro-ao-solicitar-recuperacao-de-senha.png) | - |

---

## Bug Identificado

| Bug ID | Funcionalidade | Descrição Resumida | Severidade | Status |
|------|----------------|-------------------|------------|--------|
| BUG-001 | Cadastro | Erro ao finalizar cadastro | Crítica | Aberto |

> Os detalhes completos do bug estão documentados na seção de **Issues do GitHub**.

---

## Impacto por Funcionalidade

- **Cadastro:** 1 caso reprovado, 1 caso bloqueado
- **Pós-cadastro:** 100% dos casos bloqueados
- **Busca de profissional:** 100% dos casos bloqueados
- **Edição de perfil:** 100% dos casos bloqueados
- **Recuperação de senha:** 1 caso bloqueado

---

## Observações Gerais

Os casos de teste marcados como **BLOQUEADOS** não puderam ser executados devido ao **BUG-001** no fluxo de cadastro que impede a criação de conta e, consequentemente, a autenticação da pessoa usuária no sistema.

Apesar do bloqueio, os cenários foram especificados com base no comportamento esperado do sistema e mantidos para fins de rastreabilidade e cobertura funcional.

---