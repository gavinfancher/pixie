#!/usr/bin/env bash
# Install Docker and let ubuntu run it without sudo (from its next login).
set -euo pipefail

apt-get install -y docker.io
usermod -aG docker ubuntu
