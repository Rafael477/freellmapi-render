#!/bin/sh
set -eu

# Se ENCRYPTION_KEY já vier válida (64 hex), usa ela.
# Senão, deriva de ENCRYPTION_SEED (gerada pelo Render) via SHA-256.
if ! printf '%s' "${ENCRYPTION_KEY:-}" | grep -Eq '^[0-9a-fA-F]{64}$'; then
  if [ -z "${ENCRYPTION_SEED:-}" ]; then
    echo "ERRO: defina ENCRYPTION_SEED (generateValue no render.yaml) ou ENCRYPTION_KEY (64 hex)." >&2
    exit 1
  fi
  ENCRYPTION_KEY="$(printf '%s' "$ENCRYPTION_SEED" | sha256sum | cut -d' ' -f1)"
  export ENCRYPTION_KEY
fi

# Render injeta PORT; sem ela, usa a porta padrão do FreeLLMAPI.
export PORT="${PORT:-3001}"
export HOST="${HOST:-0.0.0.0}"

exec "$@"
