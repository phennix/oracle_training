#!/bin/bash
set -e

# Start LiteLLM Proxy in the background
nohup litellm --config /app/litellm_config.yaml --host 0.0.0.0 --port 4000 > /var/log/litellm.log 2>&1 &

# Start SSH server in the foreground
exec /usr/sbin/sshd -D
