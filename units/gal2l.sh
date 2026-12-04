#!/usr/bin/env bash
re='^-?[0-9]+(\.[0-9]+)?$'
if [[ ! $1 =~ $re ]]; then
  echo "usage: $(basename "$0") <number>" >&2
  exit 2
fi
LC_ALL=C awk -v n="$1" 'BEGIN { printf "%s gal = %.2f L\n", n, n * 3.785412 }'
