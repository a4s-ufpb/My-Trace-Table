#!/bin/sh
# Substitui o placeholder da VITE_API_URL pelo valor da env em runtime.
set -e

PLACEHOLDER="__VITE_API_URL__"
VALUE="${VITE_API_URL:-}"

# Escapa caracteres especiais do sed (\, & e o delimitador |)
ESCAPED=$(printf '%s' "$VALUE" | sed -e 's/[\\&|]/\\&/g')

echo "[replace-env] Substituindo $PLACEHOLDER por '${VALUE:-<vazio, usando fallback do código>}'"

COUNT=0
for file in $(grep -rl "$PLACEHOLDER" /usr/share/nginx/html 2>/dev/null || true); do
  sed -i "s|$PLACEHOLDER|$ESCAPED|g" "$file"
  COUNT=$((COUNT + 1))
done

echo "[replace-env] Replace executado com sucesso em $COUNT arquivo(s)."
