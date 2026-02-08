# Registro de Teste de Acessibilidade

Este documento registra a execução dos testes de acessibilidade realizados na plataforma Lacrei Saúde, conforme os critérios definidos no desafio técnico, com foco em navegação via teclado, uso de leitores de tela e contraste de cores.

---

## Informações Gerais

- **Projeto:** Lacrei Saúde-Desafio Técnico QA  
- **Ambiente:** Staging  
- **Plataforma:** Web
- **Ferramentas utilizadas:** Google Lighthouse, DevTools  
- **Leitor de tela:** NVDA  
- **Perfil testado:** Pessoa usuária paciente  
- **Responsável pela execução:** Miguel Ferreira Costa  
- **Data da execução:** 06/02/2026  

---

## Legenda de Status

- **EXECUTADO** – Validação realizada completamente conforme o cenário definido  
- **PARCIAL** – Parcialmente executado devido a dependência ou defeito  
- **BLOQUEADO** – Não pôde ser executado devido a dependência ou defeito   

---

## Cenários de Teste Planejados

| ID | Cenário | Critério Avaliado |
|----|--------|------------------|
| TA-01 | Navegação via teclado nas telas públicas | Acessibilidade por teclado |
| TA-02 | Uso de leitor de tela em telas públicas | Leitura correta de elementos |
| TA-03 | Contraste de cores e legibilidade | Nota ≥ 90 no Lighthouse |
| TA-04 | Navegação acessível em fluxos autenticados | Teclado e leitor de tela |

---

## Execução dos Testes

| ID | Cenário Avaliado | Status | Evidência | Observações |
|----|-----------------|--------|-----------|-------------|
| TA-01 | Navegação via teclado nas telas públicas | **EXECUTADO** | [Vídeo - Navegação via teclado](evidencias/TA-01-sucesso-navegacao-via-teclado.mp4) | Foco visível e navegação sequencial adequada |
| TA-02 | Uso de leitor de tela (NVDA) nas telas públicas | **EXECUTADO** | [Video - Navegação com Leitor de tela NVDA](evidencias/TA-02-sucesso-leitor-nvda.mp4)<br>[Log gerado pelo NVDA](evidencias/TA-02-log-nvda.txt) | Elementos lidos corretamente |
| TA-03 | Contraste de cores e legibilidade (Lighthouse) | **EXECUTADO** | [Registro do teste de acessibilidade no Lighthouse](evidencias/TA-03-acessibilidade-lighthouse-nota-96.html) | Nota de acessibilidade acima de 90 (**96/100**) |
| TA-04 | Navegação acessível em fluxos autenticados | **BLOQUEADO** |-| Dependente do cadastro da pessoa usuária – BUG-001 (Erro ao finalizar cadastro) |

---

## Resumo da Execução

| Indicador | Quantidade |
|----------|------------|
| Total de cenários planejados | 4 |
| Cenários executados | 3 |
| Cenários bloqueados | 1 |
| Taxa de execução | 75% |

**Observação:**  
O cenário TA-04 não pôde ser executado devido ao **BUG-001**, que impede a criação de conta e o acesso a fluxos autenticados.

---

## Observações Gerais

Os testes de acessibilidade foram executados prioritariamente em **fluxos públicos**, permitindo a validação de navegação via teclado, leitura por leitor de tela e contraste de cores.

Os fluxos que exigem autenticação não puderam ser avaliados devido a um defeito crítico previamente identificado no fluxo de cadastro, mantendo os cenários bloqueados para fins de rastreabilidade.

---