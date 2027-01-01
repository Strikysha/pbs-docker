# Second PBS for Synology: Debian + official Proxmox no-subscription repo (AGPL, unsupported by Proxmox).
# Keep PBS version >= the source PBS (CT 109) so pull-sync works.
FROM debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979

ARG PBS_VERSION=4.2.16-3

RUN set -eu; \
    printf '%s\n' "$PBS_VERSION" | grep -Eq '^[0-9]+(\.[0-9]+)*-[0-9]+$'; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl gnupg procps; \
    curl -fsSL https://enterprise.proxmox.com/debian/proxmox-archive-keyring-trixie.gpg \
      -o /usr/share/keyrings/proxmox-archive-keyring.gpg; \
    echo "136673be77aba35dcce385b28737689ad64fd785a797e57897589aed08db6e45  /usr/share/keyrings/proxmox-archive-keyring.gpg" | sha256sum -c -; \
    echo "deb [signed-by=/usr/share/keyrings/proxmox-archive-keyring.gpg] https://download.proxmox.com/debian/pbs trixie pbs-no-subscription" \
      > /etc/apt/sources.list.d/pbs.list; \
    printf '#!/bin/sh\nexit 101\n' > /usr/sbin/policy-rc.d; \
    chmod +x /usr/sbin/policy-rc.d; \
    apt-get update; \
    apt-get install -y --no-install-recommends "proxmox-backup-server=${PBS_VERSION}"; \
    rm -rf /var/lib/apt/lists/*

COPY entrypoint.sh /entrypoint.sh
RUN chmod 0755 /entrypoint.sh

EXPOSE 8007
VOLUME ["/etc/proxmox-backup", "/var/lib/proxmox-backup", "/datastore"]
HEALTHCHECK --interval=30s --timeout=10s --start-period=120s --retries=3 \
  CMD curl -kfsS --max-time 5 https://127.0.0.1:8007/api2/json/version >/dev/null || exit 1
ENTRYPOINT ["/entrypoint.sh"]
