#!/bin/sh

ENV_FILE="/usr/share/nginx/html/env.js"

echo "window.__ENV__ = {" > $ENV_FILE

FIRST=true

for VAR in $(env | grep '^VITE_' | cut -d= -f1); do
  VALUE=$(printenv "$VAR" | sed 's/\\/\\\\/g; s/"/\\"/g')

  if [ "$FIRST" = true ]; then
    FIRST=false
  else
    echo "," >> $ENV_FILE
  fi

  echo "  $VAR: \"$VALUE\"" >> $ENV_FILE
done

echo "};" >> $ENV_FILE

exec nginx -g "daemon off;"