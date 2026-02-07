import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("que a pessoa usuária acessa a página de cadastro", () => {
  cy.visit("/saude/paciente/cadastrar");
});

// Cadastro com dados válidos


When("preenche todos os campos obrigatórios com dados válidos", () => {
  cy.preencherFormularioValido();
});

When("confirma o cadastro", () => {
  cy.get('button[aria-label="Criar cadastro no site Lacrei Saúde"]').click();
});

Then("o sistema deve redirecionar a pessoa usuária para fluxo de pós-cadastro", () => {
  cy.url().should("include", "/pos-cadastro");
});


// Cadastro com formulário incompleto


When("deixa de preencher ao menos um campo obrigatório", () => {
  cy.preencherFormularioIncompleto();
});


// Cadastro com e-mail inválido


When("preenche o campo e-mail com um valor inválido", () => {
  cy.preencherEmailInvalido();
});


// Cadastro com e-mail diferente


When("preenche o campo e-mail e o campo de confirmação de e-mail com valores diferentes", () => {
  cy.preencherEmailDiferente();
});


// Cadastro com Senha Inválida


When("preenche o campo de senha fora dos critérios definidos", () => {
  cy.preencherSenhaInvalida();
});

Then("o sistema deve indicar visualmente quais critérios de senha não foram atendidos", () => {
  cy.get('button[aria-label="Criar cadastro no site Lacrei Saúde"]').should("be.disabled");
});
 


// Cadastro com Senha Diferente


When("preenche o campo de senha e o campo de confirmação de senha com valores diferentes", () => {
  cy.preencherSenhaDiferente();
});
 


// Acessar pagina de termos de uso


When("solicita visualizar os termos de uso", () => {
  cy.get('a[aria-label="Ir para termos de uso"]').click();
});

Then("o sistema deve redirecionar a pessoa usuária para a página de termos de uso", () => {
  cy.url().should("include", "/termos-de-uso");
});


// Acessar pagina de política de privacidade


When("solicita visualizar a política de privacidade", () => {
  cy.get('a[aria-label="Ir para política de privacidade"]').click();
});

Then("o sistema deve redirecionar a pessoa usuária para a página de política de privacidade", () => {
  cy.url().should("include", "/politica-de-privacidade");
});


// Sair do cadastro

When("interrompe o processo de cadastro por meio da navegação do sistema", () => {
  cy.visit('https://paciente-staging.lacreisaude.com.br/')
});

Then("deve redirecionar a pessoa usuária para a página de login", () => {
  cy.contains('p', 'Entre ou crie sua conta Lacrei Saúde.', { timeout: 10000 }).should('be.visible');
});


// Botão Inativo

Then("não deve ser possível confirmar o cadastro", () => {
  cy.get('button[aria-label="Criar cadastro no site Lacrei Saúde"]').should("be.disabled");
});