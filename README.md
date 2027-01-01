# pbs-docker

Proxmox Backup Server in Docker (Debian trixie + the official no-subscription repository). This is unsupported by Proxmox and is used as an off-site pull-sync target.

Image: `ghcr.io/strikysha/pbs-docker:latest` and `:<PBS_VERSION>`. The image is amd64-only. Keep the target PBS version at least as high as the source PBS version.

## Build and publish

- Pull requests build the latest PBS package without publishing it; pushes to `main` run this read-only validation and the publisher. The PR workflow has only `contents: read` permission.
- The publish workflow runs on pushes to `main`, daily at 05:00 UTC, and manually. Main pushes always rebuild so Dockerfile/entrypoint changes reach GHCR; the daily run skips an existing PBS version tag and only retags `:latest`. Manual builds publish the version tag and never move `:latest`.
- Published builds use BuildKit cache, SBOM and provenance attestations. Action references are pinned to commit SHAs; Dependabot checks GitHub Actions and the Debian base image weekly.

## Review and repository roles

The active `Protect main` ruleset requires pull requests, the `build-image` check, resolved conversations, and up-to-date branches; it blocks force-pushes and branch deletion. It has no bypass actors.

This repository currently has one human maintainer, so the ruleset does not require human approvals. Dependabot requests review from `@Strikysha`; the owner reviews bot PRs and self-reviews authored PRs alongside the required build check. Add a second trusted maintainer before requiring approvals or CODEOWNERS; do not treat a bot review or the PR author's self-review as independent approval.

Keep repository administration with the owner/admin. Grant `write` only to trusted contributors who need to push or merge; use `triage` for issue/PR coordination.

The CI workflow does not publish packages or use repository secrets on pull requests. The publishing job receives `packages: write` only on `main`.
