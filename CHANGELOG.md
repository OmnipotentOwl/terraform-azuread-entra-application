## [2.0.0](https://github.com/OmnipotentOwl/terraform-azuread-entra-application/compare/v1.0.0...v2.0.0) (2026-12-15)

### ⚠ BREAKING CHANGES

* Callers must configure desired application and service principal owners explicitly and migrate existing application-owner state before upgrading to avoid removing tracked ownership.\n\nCo-authored-by: Copilot App <223556219+Copilot@users.noreply.github.com>

### Bug Fixes

* externalize application owners ([469c8df](https://github.com/OmnipotentOwl/terraform-azuread-entra-application/commit/469c8df25a5ffa81052328a6f070fa17f08b3a06))

### Documentation

* add ownership upgrade migration guidance ([476d6b5](https://github.com/OmnipotentOwl/terraform-azuread-entra-application/commit/476d6b5bb13b58e7e828ee17d15fdf4b0d21a431))

## 1.0.0 (2026-12-15)

### Features

* release initial Entra application registration module ([0af1e91](https://github.com/OmnipotentOwl/terraform-azuread-entra-application/commit/0af1e91d27a98a2fedded3142b77ec77f4a7cad4))
