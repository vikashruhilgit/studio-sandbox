#!/usr/bin/env bash
re='^-?[0-9]+(\.[0-9]+)?$'
if [[ ! $1 =~ $re ]]; then
  echo "usage: $(basename "$0") <number>" >&2
  exit 2
fi
LC_ALL=C awk -v n="$1" 'BEGIN { printf "%s C = %.1f F\n", n, n * 9 / 5 + 32 }'
