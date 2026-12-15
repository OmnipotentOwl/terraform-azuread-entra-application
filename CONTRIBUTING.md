# Contributing

## Validation and releases

Pull requests run the separate CI and Terraform test workflows. The release
workflow runs both on pushes to `main` before attempting a release. CI checks
formatting and validates the minimum supported and latest Terraform versions;
the mocked tests do not require Azure credentials.

Use conventional commit messages (for example, `fix: correct an input` or
`feat: add an option`). PR titles are checked for the same format; use squash
merges with the PR title as the commit message, or ensure merged commits follow
the convention. After CI and tests pass on `main`, semantic-release updates
`CHANGELOG.md` and creates a version tag and GitHub release for eligible changes.

The PR title check uses the workflow from the pull request, so contributors can
change the check in their PR. Review the title and any workflow changes when
merging.

To enable releases, add a dedicated SSH deploy key with write access in the
repository's **Settings > Deploy keys**, and save its private key as the Actions
secret `RELEASE_DEPLOY_KEY`. The key must be usable non-interactively. The
deploy key pushes the changelog commit and tag; `GITHUB_TOKEN` creates the
GitHub release and needs repository contents write permission. Branch and tag
protection must allow the deploy key to push to `main` and create release tags.
The release commit includes `[skip ci]` to avoid starting another release.
