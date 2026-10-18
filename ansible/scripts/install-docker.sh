#!/usr/bin/env bash
# Install Docker and let ubuntu run it without sudo (from its next login).
set -euo pipefail

apt-get install -y docker.io
apt-get install -y docker-compose-v2
usermod -aG docker ubuntu

docker completion bash | sudo tee /etc/bash_completion.d/docker > /dev/null
