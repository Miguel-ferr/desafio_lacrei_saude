# Teste de Desempenho — Versão Mobile

Este documento registra o planejamento e a execução dos testes de desempenho realizados na plataforma **Lacrei Saúde**, conforme escopo definido no desafio técnico de QA.

---

## Objetivo

Definir um cenário de teste de desempenho para validar:

- O **tempo de resposta das operações críticas** da plataforma
- A **estabilidade do sistema sob carga**, considerando múltiplos acessos simultâneos (ex.: 30 usuários)

---

## Informações Gerais

- **Projeto:** Lacrei Saúde — Desafio Técnico QA  
- **Ambiente:** Staging  
- **Plataforma:** Web (Mobile ≤ 600px)  
- **Navegador:** Google Chrome (DevTools – modo mobile)  
- **Ferramentas utilizadas:** Google Lighthouse, DevTools  
- **Perfil testado:** Pessoa usuária paciente  
- **Responsável pela execução:** Miguel Ferreira Costa  
- **Data da execução:** 05/02/2026 

---

## Legenda de Status

- **EXECUTADO** – Executado com sucesso  
- **PARCIAL** - Parcialmente executado devido a dependência ou defeito  
- **BLOQUEADO** – Não pôde ser executado devido a dependência ou defeito  

---

## Operações Críticas Consideradas

As seguintes operações foram consideradas críticas por envolverem regras de negócio, processamento backend e dependência de autenticação:

- Cadastro
- Busca de profissionais
- Edição de perfil da pessoa usuária

---

## Cenários de Teste Planejados

| ID | Cenário | Métrica Avaliada |
|----|--------|------------------|
| TD-01 | Avaliar tempo de resposta das operações críticas | Tempo de resposta |
| TD-02 | Avaliar estabilidade do sistema sob carga (30 usuários simultâneos) | Estabilidade |

---

## Execução dos Testes

### 1. TD-01 — Tempo de Resposta das Operações Críticas

| ID | Operação Avaliada | Status | Evidências | Observações |
|----|------------------|--------|------------|-------------|
| TD-01.1 | Cadastro | **PARCIAL** | [Registro do teste de desempenho no Lighthouse](evidencias/TD-01-1-performance-lighthouse-nota-63.html) | Acesso à funcionalidade executado com nota de performance **63/100** no Lighthouse, porém BUG-001 impede a finalização do fluxo |
| TD-01.2 | Busca de profissionais | **BLOQUEADO** | - | Dependente de criação de conta (BUG-001) |
| TD-01.3 | Edição de perfil da pessoa usuária | **BLOQUEADO** | - | Dependente de autenticação (BUG-001) |

---

### 2. TD-02 — Estabilidade sob Carga

| ID | Cenário | Status | Evidências | Observações |
|----|--------|--------|------------|-------------|
| TD-02 | Simulação de 30 usuários simultâneos | **BLOQUEADO** |-  | O BUG-001 impede a execução dos fluxos críticos |

---

## Resultados

- O tempo de resposta das operações críticas **não pôde ser totalmente medido**, pois os fluxos avaliados estão bloqueados por defeito crítico.
- O teste de estabilidade sob carga **não pôde ser executado**, devido ao bloqueio do fluxo principal de cadastro.

Nenhum resultado foi inferido sem execução válida.

---

## Bug Relacionado

| Bug ID | Funcionalidade | Descrição | Severidade |
|------|----------------|-----------|------------|
| BUG-001 | Cadastro | Erro ao finalizar cadastro | Crítica |

---

## Observações Finais

Os testes de desempenho foram planejados conforme solicitado no desafio técnico, porém sua execução completa foi impedida por um defeito crítico no fluxo de cadastro.

Os cenários foram mantidos para fins de rastreabilidade, evidenciando o impacto direto do defeito sobre métricas de desempenho e estabilidade do sistema.
