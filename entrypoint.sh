#!/bin/bash
set -Eeuo pipefail

mkdir -p /run/proxmox-backup
chown -R backup:backup /run/proxmox-backup
[ "$(stat -c %U /datastore)" = backup ] || chown backup:backup /datastore

LIB=/usr/lib/x86_64-linux-gnu/proxmox-backup
"$LIB/proxmox-backup-api" &
api_pid=$!
runuser -u backup -- "$LIB/proxmox-backup-proxy" &
proxy_pid=$!

# shellcheck disable=SC2329 # Called indirectly by the EXIT trap.
cleanup() {
  local status=$?
  trap - EXIT INT TERM
  kill "$api_pid" "$proxy_pid" 2>/dev/null || true
  wait "$api_pid" 2>/dev/null || true
  wait "$proxy_pid" 2>/dev/null || true
  exit "$status"
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

if wait -n "$api_pid" "$proxy_pid"; then
  echo 'A PBS service exited unexpectedly' >&2
  exit 1
else
  status=$?
  printf 'A PBS service exited unexpectedly (status %s)\n' "$status" >&2
  exit "$status"
fi
