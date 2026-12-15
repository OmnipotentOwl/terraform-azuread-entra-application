# Agent instructions

## Repository layout

This is a Terraform module for Microsoft Entra application registrations.
Root `.tf` files define the public module. The local module in
`modules/azuread-app-federated-identity` manages federated identity credentials.
Mocked plan tests live in each module's `tests` directory.

## Making changes

- Follow the existing Terraform style and preserve public input and output
  compatibility unless a breaking change is explicitly requested.
- Keep changes focused and add mocked plan tests for changed behavior.
- Tests must not require Azure credentials or create live resources. Do not run
  `terraform apply` as a validation step.
- Update consumer documentation in `README.md` when module usage changes.
  Contributor, CI/CD, and release guidance belongs in `CONTRIBUTING.md`.
- Pin external GitHub Actions to full commit hashes with release version
  comments. Dependabot maintains these pins.
- Keep validation, tests, and releases in separate workflows. Release must
  depend on successful validation and tests.

## Validation

Run `terraform fmt -check -recursive -diff` from the repository root.
For both the root module and `modules/azuread-app-federated-identity`, run
`terraform init -backend=false -input=false` followed by `terraform validate`.
Run `terraform test` in both module directories with Terraform 1.7 or newer,
which supports mocked providers. CI also validates Terraform 1.3.8 compatibility.

Initialization may generate `.terraform.lock.hcl` files. Do not include
incidental generated files in a change.
When editing workflows, run `actionlint` if available.

## Conventional commits

This repository uses semantic-release with the `conventionalcommits` preset.
All commits and pull request titles must follow Conventional Commits:

`type(optional-scope): description`

- Use `feat` for new functionality and `fix` for bug fixes. These trigger minor
  and patch releases, respectively.
- Use appropriate non-release types such as `ci`, `docs`, `test`, `refactor`,
  `build`, or `chore` for other changes.
- Mark breaking changes with `!` after the type or scope, and explain them in a
  `BREAKING CHANGE:` footer. Breaking changes trigger a major release.
- Keep descriptions concise and accurate. Do not use `feat` or `fix` for
  documentation or workflow-only changes just to trigger a release.
- Ensure squash merge commit messages use the conventional PR title. Otherwise,
  every merged commit must follow the convention.
- Do not manually edit `CHANGELOG.md` or create release tags. The release
  workflow manages them.

Examples: `feat: support an additional claim`, `fix: correct credential inputs`,
`ci: pin workflow actions`, and `feat!: remove a deprecated input`.

Keep CI/CD and release documentation in `CONTRIBUTING.md`, not the
marketplace-facing `README.md`.
