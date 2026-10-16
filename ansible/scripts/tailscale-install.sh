#!/usr/bin/env bash
# Install Tailscale, join the tailnet, and let ubuntu run it without sudo.
#   sudo TS_AUTHKEY=tskey-auth-... ./tailscale-install.sh
set -euo pipefail

curl -fsSL https://tailscale.com/install.sh | sh
tailscale up --auth-key="${TS_AUTHKEY:?TS_AUTHKEY is empty}" --hostname="$(hostname)" --operator=ubuntu --timeout=2m
