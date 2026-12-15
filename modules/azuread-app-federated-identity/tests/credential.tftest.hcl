mock_provider "azuread" {}

variables {
  application_id = "/applications/00000000-0000-0000-0000-000000000001"
  display_name   = "github"
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:example/project:ref:refs/heads/main"
}

run "default_audience" {
  command = plan

  assert {
    condition     = azuread_application_federated_identity_credential.this.display_name == "fid-github"
    error_message = "The credential name must include the fid prefix."
  }

  assert {
    condition     = toset(azuread_application_federated_identity_credential.this.audiences) == toset(["api://AzureADTokenExchange"])
    error_message = "The default audience must be the Azure AD token exchange."
  }
}

run "custom_audience" {
  command = plan

  variables {
    audience = "custom-audience"
  }

  assert {
    condition     = toset(azuread_application_federated_identity_credential.this.audiences) == toset(["custom-audience"])
    error_message = "The credential must use the configured audience."
  }
}
