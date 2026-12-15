# Agent instructions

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
