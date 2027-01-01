# pbs-docker

Proxmox Backup Server in Docker (Debian trixie + the official no-subscription repository). This is unsupported by Proxmox and is used as an off-site pull-sync target.

Image: `ghcr.io/strikysha/pbs-docker:latest` and `:<PBS_VERSION>`. The image is amd64-only. Keep the target PBS version at least as high as the source PBS version.

## Build and publish

- Pull requests and pushes to `main` resolve the latest PBS package version and build the image without publishing it. This workflow has only `contents: read` permission.
- The publish workflow runs on pushes to `main`, daily at 05:00 UTC, and manually. It publishes the version tag and updates `:latest` only for automatic builds. A manually selected PBS version never moves `:latest`.
- Published builds use BuildKit cache, SBOM and provenance attestations. Action references are pinned to commit SHAs; Dependabot checks GitHub Actions and the Debian base image weekly.

## Review and repository roles

Repository settings are not managed by these workflow files. Configure a ruleset for `main` in GitHub settings:

- Require pull requests, the `build-image` check, and resolved conversations; block force-pushes and branch deletion.
- This repository currently has one human maintainer. Do not require human approvals yet: the PR author cannot approve their own change, and there is no independent reviewer. The owner should review Dependabot PRs and self-review authored PRs alongside the required build check. Add a second trusted maintainer before requiring approvals or CODEOWNERS.
- Keep repository administration with the owner/admin. Grant `write` only to trusted contributors who need to push or merge; use `triage` for issue/PR coordination. Do not treat a bot review or the PR author's self-review as independent approval.

The CI workflow does not publish packages or use repository secrets on pull requests. The publishing job receives `packages: write` only on `main`.
