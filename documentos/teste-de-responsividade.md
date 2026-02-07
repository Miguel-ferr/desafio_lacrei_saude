# Teste de Responsividade — Versão Web

Este documento registra o planejamento e a execução dos testes de responsividade realizados na plataforma **Lacrei Saúde**, conforme escopo definido no desafio técnico de QA.

---

## Objetivo

Validar o comportamento responsivo da aplicação em diferentes resoluções, assegurando:

- Correta adaptação de **layout**
- Manutenção da **funcionalidade**
- Boa **usabilidade** em dispositivos Mobile e Desktop

---

## Informações Gerais

- **Projeto:** Lacrei Saúde — Desafio Técnico QA  
- **Ambiente:** Staging  
- **Plataformas avaliadas:**  
  - Mobile (≤ 600px)  
  - Desktop (> 1024px)  
- **Ferramentas utilizadas:** Google Chrome, DevTools
- **Perfil testado:** Pessoa usuária paciente  
- **Responsável pela execução:** Miguel Ferreira Costa  
- **Data da execução:** 06/02/2026  

---

## Legenda de Status

- **PASSOU** – Comportamento responsivo conforme esperado  
- **FALHOU** – Problema de layout, funcionalidade ou usabilidade  
- **PARCIAL** – Validado parcialmente devido a limitação técnica ou defeito conhecido  
- **BLOQUEADO** – Não pôde ser validado por dependência de outra funcionalidade  

---

## Cenários de Teste Planejados

| ID | Cenário | Dispositivo |
|----|--------|-------------|
| TR-01 | Validação de layout em telas Mobile | Mobile |
| TR-02 | Validação de funcionalidade em telas Mobile | Mobile |
| TR-03 | Validação de layout em telas Desktop | Desktop |
| TR-04 | Validação de funcionalidade em telas Desktop | Desktop |
| TR-05 | Validação de fluxos autenticados responsivos | Mobile e Desktop |

---

## Execução dos Testes

### 1. Mobile (≤ 600px)

| ID | Cenário Avaliado | Status | Evidências | Observações |
|----|-----------------|--------|------------|-------------|
| TR-01 | Layout em telas públicas | **FALHOU** | [print - Scroll indevido](evidencias/TR-01-erro-scroll-indevido-politica-de-privacidade.png)<br>[print - scroll indevido](evidencias/TR-01-erro-scroll-indevido-termos-de-uso.png) | BUG-002 – Scroll horizontal indevido em páginas públicas no mobile |
| TR-02 | Funcionalidade e usabilidade em telas públicas | **PASSOU** | [print - funcionalidade e usabilidade](evidencias/TR-02-sucesso-funcionalidade-mobile.png) | Interações funcionais e navegação fluida |

---

### 2. Desktop (> 1024px)

| ID | Cenário Avaliado | Status | Evidências | Observações |
|----|-----------------|--------|------------|-------------|
| TR-03 | Layout em telas públicas | **PASSOU** | [print - layout](evidencias/TR-03-sucesso-responsividade-desktop.png) | Layout adequado para telas largas |
| TR-04 | Funcionalidade e usabilidade em telas públicas | **PASSOU** | [print - funcionalidade e usabilidade](evidencias/TR-04-sucesso-funcionalidade-desktop.png) | Elementos clicáveis e bem distribuídos |

---

### 3. Fluxos Autenticados

| ID | Cenário Avaliado | Status | Evidências | Observações |
|----|-----------------|--------|------------|-------------|
| TR-05 | Responsividade em fluxos autenticados | **BLOQUEADO** | — | Dependente da criação de conta (BUG-001) |

---

## Bug Identificado

| Bug ID | Funcionalidade | Descrição Resumida | Severidade | Status |
|------|----------------|-------------------|------------|--------|
| BUG-002 | Layout em telas públicas | Scroll horizontal indevido | Baixa | Aberto |

> Os detalhes completos do bug estão documentados na seção de **Issues do GitHub**.

---

## Bug Relacionado

| Bug ID | Funcionalidade | Descrição | Severidade |
|------|----------------|-----------|------------|
| BUG-001 | Cadastro | Erro ao finalizar cadastro | Crítica |

---

## Observações Finais

Os testes de responsividade foram executados com sucesso em **telas públicas**, tanto em Mobile quanto em Desktop, validando layout, funcionalidade e usabilidade conforme esperado.

A validação de fluxos autenticados não pôde ser realizada devido a um defeito crítico previamente identificado no fluxo de cadastro, mantendo o cenário bloqueado para fins de rastreabilidade e transparência.
