#!/bin/bash
set -eu
mkdir -p /run/proxmox-backup
chown -R backup:backup /run/proxmox-backup /datastore

LIB=/usr/lib/x86_64-linux-gnu/proxmox-backup
"$LIB/proxmox-backup-api" &
sleep 3
runuser -u backup -- "$LIB/proxmox-backup-proxy" &
wait -n
exit 1
