#!/bin/sh
# Substitui o placeholder da VITE_API_URL pelo valor da env em runtime.
set -e

PLACEHOLDER="__VITE_API_URL__"
VALUE="${VITE_API_URL:-}"

# Escapa caracteres especiais do sed (\, & e o delimitador |)
ESCAPED=$(printf '%s' "$VALUE" | sed -e 's/[\\&|]/\\&/g')

grep -rl "$PLACEHOLDER" /usr/share/nginx/html 2>/dev/null | while read -r file; do
  sed -i "s|$PLACEHOLDER|$ESCAPED|g" "$file"
done
