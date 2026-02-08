# Bugs Identificados

Este documento consolida os defeitos identificados durante a execução dos testes manuais.
Os detalhes completos estão registrados nas **Issues do GitHub**.

---

## BUG-001 – Erro ao finalizar cadastro

- **Funcionalidade:** Cadastro
- **Severidade:** Crítica
- **Status:** Aberto
- **Impacto:** Bloqueia a criação de conta e impede a execução de fluxos dependentes de autenticação
- **Casos afetados:** 
  - Testes manuais: CT-01, CT-04, CT-11 a CT-19, CT-21
  - Teste de desempenho: TD-01.2, TD-01.3, TD-02
  - Teste de acessibilidade: TA-04
  - Teste de responsividade: TR-05
- **Issue relacionada:** #1

---

## BUG-002 – Scroll horizontal indevido em páginas públicas no mobile

- **Funcionalidade:** Layout das páginas públicas "Termos de Uso" e "Política de Privacidade"
- **Severidade:** Baixa
- **Status:** Aberto
- **Impacto:** Prejudica a usabilidade e a experiência em dispositivos móveis
- **Casos afetados:** TR-01
- **Issue relacionada:** #2

---

BUG-001 Erro ao finalizar cadastro com dados válido

Ao tentar finalizar o cadastro com todos os campos preenchidos corretamente, o sistema não conclui a criação da conta.
Ao clicar no botão Cadastrar, é exibida a seguinte mensagem de erro:

“Ocorreu um erro inesperado ao se comunicar com o servidor. Tente novamente mais tarde.”

O erro ocorre de forma consistente, impedindo o fluxo de cadastro.

**Ambiente**

Plataforma: Web

Versão: Mobile e Desktop

Ambiente: Staging

Navegador: Chrome / Electron (Cypress)

**Passos para reproduzir**

- Acessar a página de cadastro

- Preencher todos os campos obrigatórios com dados válidos

- Marcar as checkboxes

- Clicar no botão Cadastrar

**Resultado esperado**

- Conta criada

- Redirecionamento para fluxo pós-cadastro (login ou área logada)

**Resultado atual**

- Exibição da mensagem de erro de comunicação com o servidor

- Conta não é criada

**Impacto**

Bloqueia totalmente a criação de novas contas e impede a execução de fluxos dependentes de autenticação.

**Casos afetados**

Testes manuais: CT-01, CT-04, CT-11 a CT-19, CT-21

Teste de desempenho: TD-01.2, TD-01.3, TD-02

Teste de acessibilidade: TA-04

Teste de responsividade: TR-05

**Severidade**

Crítica

**Evidência**
🐞 Issue #2 — BUG-002

As páginas públicas “Termos de Uso” e “Política de Privacidade” apresentam scroll horizontal quando acessadas em dispositivos móveis, o que não deveria ocorrer.

**Ambiente**

Plataforma: Web

Versão: Mobile

Ambiente: Staging

Navegador: Chrome Mobile / Emulação mobile

**Passos para reproduzir**

- Acessar a página de cadastro

- Clicar em Termos de Uso ou Política de Privacidade

- Visualizar a página em viewport mobile

- Tentar rolar horizontalmente a tela

**Resultado esperado**

- Página ajustada corretamente à largura da tela

- Nenhum scroll horizontal

**Resultado atual**

- Scroll horizontal presente

- Conteúdo extrapola a largura da viewport

**Impacto**

Prejudica a usabilidade e a experiência do usuário em dispositivos móveis, podendo causar confusão ou leitura inadequada do conteúdo.

**Casos afetados**

Teste de responsividade: TR-01

**Severidade**

Baixa

**Evidências**