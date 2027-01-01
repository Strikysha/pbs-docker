# pbs-docker

Proxmox Backup Server in Docker (Debian trixie + the official no-subscription repository). This is unsupported by Proxmox and is used as an off-site pull-sync target.

Image: `ghcr.io/strikysha/pbs-docker:latest` and `:<PBS_VERSION>`. The image is amd64-only. Keep the target PBS version at least as high as the source PBS version.

## Build and publish

- Pull requests and pushes to `main` resolve the latest PBS package version and build the image without publishing it. This workflow has only `contents: read` permission.
- The publish workflow runs on pushes to `main`, daily at 05:00 UTC, and manually. It publishes the version tag and updates `:latest` only for automatic builds. A manually selected PBS version never moves `:latest`.
- Published builds use BuildKit cache, SBOM and provenance attestations. Action references are pinned to commit SHAs; Dependabot checks GitHub Actions and the Debian base image weekly.

## Review and repository roles

The active `Protect main` ruleset requires pull requests, the `build-image` check, resolved conversations, and up-to-date branches; it blocks force-pushes and branch deletion. It has no bypass actors.

This repository currently has one human maintainer, so the ruleset does not require human approvals. Dependabot requests review from `@Strikysha`; the owner reviews bot PRs and self-reviews authored PRs alongside the required build check. Add a second trusted maintainer before requiring approvals or CODEOWNERS; do not treat a bot review or the PR author's self-review as independent approval.

Keep repository administration with the owner/admin. Grant `write` only to trusted contributors who need to push or merge; use `triage` for issue/PR coordination.

The CI workflow does not publish packages or use repository secrets on pull requests. The publishing job receives `packages: write` only on `main`.
