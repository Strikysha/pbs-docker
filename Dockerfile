# Second PBS for Synology: Debian + official Proxmox no-subscription repo (AGPL, unsupported by Proxmox).
# Keep PBS version >= the source PBS (CT 109) so pull-sync works.
FROM debian:trixie-slim

ARG PBS_VERSION=4.2.16-3

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl gnupg procps \
 && curl -fsSL https://enterprise.proxmox.com/debian/proxmox-archive-keyring-trixie.gpg \
      -o /usr/share/keyrings/proxmox-archive-keyring.gpg \
 && echo "deb [signed-by=/usr/share/keyrings/proxmox-archive-keyring.gpg] http://download.proxmox.com/debian/pbs trixie pbs-no-subscription" \
      > /etc/apt/sources.list.d/pbs.list \
 && printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d && chmod +x /usr/sbin/policy-rc.d \
 && apt-get update \
 && apt-get install -y --no-install-recommends proxmox-backup-server=${PBS_VERSION} \
 && rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8007
VOLUME ["/etc/proxmox-backup", "/var/lib/proxmox-backup", "/datastore"]
ENTRYPOINT ["/entrypoint.sh"]
