mock_provider "azuread" {}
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

  assert {
    condition     = length(azuread_application_owner.object_id) == 0 && length(azuread_application_owner.groups) == 0 && length(azuread_application_owner.users) == 0
    error_message = "No application owners should be configured unless the caller supplies them."
  }

  assert {
    condition     = length(azuread_service_principal.this.owners) == 0
    error_message = "No service principal owners should be configured unless the caller supplies them."
  }
}

run "configured_owners" {
  command = plan

  variables {
    application_owners = {
      configured = {
        object_id = "00000000-0000-0000-0000-000000000001"
      }
    }

    service_principal_owners = {
      configured = {
        object_id = "00000000-0000-0000-0000-000000000002"
      }
    }
  }

  assert {
    condition     = azuread_application_owner.object_id["configured"].owner_object_id == "00000000-0000-0000-0000-000000000001"
    error_message = "The module must configure application owners supplied by the caller."
  }

  assert {
    condition     = contains(azuread_service_principal.this.owners, "00000000-0000-0000-0000-000000000002")
    error_message = "The module must configure service principal owners supplied by the caller."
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
