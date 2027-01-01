# pbs-docker

Proxmox Backup Server in Docker (Debian trixie + official no-subscription repo). Unsupported by Proxmox; used as an off-site pull-sync target.
Image: `ghcr.io/strikysha/pbs-docker:latest` and `:<PBS_VERSION>`. A daily workflow builds the newest PBS version if its tag is missing.
Keep the target PBS version >= the source PBS.
