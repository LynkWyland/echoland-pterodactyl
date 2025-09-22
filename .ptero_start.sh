cat > .ptero_start.sh << 'EOF'
#!/bin/bash
set -e
cd /home/container
export PATH="$HOME/.bun/bin:$PATH"

HOST="${HOST:-0.0.0.0}"
PORT_API="${PORT_API:-8000}"

# Start Caddy in background
caddy run --config Caddyfile --adapter caddyfile &

# Start Bun game server in foreground
exec bun game-server.ts --host "$HOST" --port "$PORT_API"
EOF
