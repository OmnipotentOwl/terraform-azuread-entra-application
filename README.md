# terraform-azuread-entra-application
Terraform module for building Entra Id Applications

## Ownership

Application and service principal owners are managed only when configured by the caller through `application_owners` and `service_principal_owners`. The module does not automatically add the identity running Terraform. Include every principal that must own the application or service principal; in particular, callers relying on `Application.ReadWrite.OwnedBy` should include the Terraform identity in both owner inputs.

## Upgrade to explicit ownership

This is a breaking change for existing configurations. Before applying the new module version:

1. Add the principals you want to retain as owners to `application_owners` and `service_principal_owners`, using their object IDs. For example:

   ```hcl
   application_owners = {
     current_caller = {
       object_id = var.terraform_caller_object_id
     }
   }

   service_principal_owners = {
     current_caller = {
       object_id = var.terraform_caller_object_id
     }
   }
   ```
2. If the previous `azuread_application_owner.this` resource is in state, move it to the matching explicit owner instance so Terraform continues managing the existing relationship without deleting it. For example, when the caller's object ID is provided under the `current_caller` key:

   ```sh
   terraform state mv \
     'azuread_application_owner.this' \
     'azuread_application_owner.object_id["current_caller"]'
   ```

   If this module is called from another module, prefix both addresses with the module path (for example, `module.application.`). If you intentionally want Terraform to stop managing the existing application owner, use `terraform state rm` for `azuread_application_owner.this` instead; this leaves the remote relationship unchanged.
3. Run a Terraform plan and confirm it preserves the intended owners before applying.
