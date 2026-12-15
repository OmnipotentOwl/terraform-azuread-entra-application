mock_provider "azuread" {
  mock_data "azuread_client_config" {
    defaults = {
      object_id = "00000000-0000-0000-0000-000000000001"
    }
  }
}
mock_provider "random" {}
mock_provider "time" {}

variables {
  app_display_name               = "Test application"
  sign_in_audience               = "AzureADMyOrg"
  federated_identity_credentials = {}
}

run "default_application" {
  command = plan

  assert {
    condition     = azuread_application_registration.this.display_name == "Test application"
    error_message = "The application display name must match the input."
  }

  assert {
    condition     = length(azuread_application_fallback_public_client.this) == 0
    error_message = "The fallback public client must be disabled by default."
  }
}

run "enable_public_client" {
  command = plan

  variables {
    enable_fallback_public_client = true
  }

  assert {
    condition     = azuread_application_fallback_public_client.this[0].enabled
    error_message = "The fallback public client must be enabled when requested."
  }
}
