import { Given } from "@badeball/cypress-cucumber-preprocessor";

Given("acessa a página de cadastro", () => {
  cy.visit("https://paciente-staging.lacreisaude.com.br/saude/paciente/cadastrar");
});
