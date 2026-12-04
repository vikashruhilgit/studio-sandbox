#!/usr/bin/env bash
if [[ ! $1 =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
  echo "usage: $(basename "$0") <number>" >&2
  exit 2
fi
LC_ALL=C awk -v n="$1" 'BEGIN { s = sprintf("%.2f", n * 0.264172); if (s ~ /^-0\.0+$/) s = substr(s, 2); printf "%s L = %s gal\n", n, s }'
