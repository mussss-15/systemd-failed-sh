#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: bash systemd-failed.sh"
  echo "List failed systemd units and print journalctl inspection hints."
}

if [[ "${1:-}" == "--help" || "${1:-}" == "-h" ]]; then
  usage
  exit 0
fi

if ! command -v systemctl >/dev/null 2>&1; then
  echo "Error: systemctl is not available on this system." >&2
  exit 1
fi

failed="$(systemctl --failed --no-pager --plain --no-legend 2>/dev/null || true)"
if [[ -z "$failed" ]]; then
  echo "No failed systemd units."
  exit 0
fi

printf '%s
' "$failed"
echo ""
echo "Tip: inspect logs with: journalctl -u <unit> -n 50 --no-pager"
