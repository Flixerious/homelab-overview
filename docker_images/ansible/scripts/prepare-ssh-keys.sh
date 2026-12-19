#!/bin/sh
for keyfile in "$@"; do
  if [ -f "$keyfile" ]; then
    [ -n "$(tail -c 1 "$keyfile" 2>/dev/null)" ] && echo "" >> "$keyfile"
    chmod 600 "$keyfile"
  fi
done