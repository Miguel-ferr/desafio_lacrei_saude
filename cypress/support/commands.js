Cypress.Commands.add("preencherFormularioValido", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#last_name').type("Ferreira");
  cy.get('#email').type("miguel.test017@gmail.com");
  cy.get('#email2').type("miguel.test017@gmail.com");
  cy.get('#password1').type("Senha@123");
  cy.get('#password2').type("Senha@123");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});

Cypress.Commands.add("preencherFormularioIncompleto", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#email').type("miguel.test017@gmail.com");
  cy.get('#email2').type("miguel.test017@gmail.com");
  cy.get('#password1').type("Senha@123");
  cy.get('#password2').type("Senha@123");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});

Cypress.Commands.add("preencherEmailInvalido", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#last_name').type("Ferreira");
  cy.get('#email').type("miguel.test017@gmail");
  cy.get('#email2').type("miguel.test017@gmail");
  cy.get('#password1').type("Senha@123");
  cy.get('#password2').type("Senha@123");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});

Cypress.Commands.add("preencherEmailDiferente", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#last_name').type("Ferreira");
  cy.get('#email').type("miguel.test017@gmail.com");
  cy.get('#email2').type("miguel.test027@gmail.com");
  cy.get('#password1').type("Senha@123");
  cy.get('#password2').type("Senha@123");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});

Cypress.Commands.add("preencherSenhaInvalida", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#last_name').type("Ferreira");
  cy.get('#email').type("miguel.test017@gmail.com");
  cy.get('#email2').type("miguel.test017@gmail.com");
  cy.get('#password1').type("Senha1123");
  cy.get('#password2').type("Senha1123");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});

Cypress.Commands.add("preencherSenhaDiferente", () => {
  cy.get('#first_name').type("Miguel");
  cy.get('#last_name').type("Ferreira");
  cy.get('#email').type("miguel.test017@gmail.com");
  cy.get('#email2').type("miguel.test017@gmail.com");
  cy.get('#password1').type("Senha@123");
  cy.get('#password2').type("Senha@124");
  cy.get('input[name="accepted_privacy_document"]').check({ force: true });
  cy.get('input[name="is_18_years_old_or_more"]').check({ force: true });
});