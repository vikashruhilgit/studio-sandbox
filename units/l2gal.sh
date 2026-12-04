#!/usr/bin/env bash
re='^-?[0-9]+(\.[0-9]+)?$'
if [[ ! $1 =~ $re ]]; then
  echo "usage: $(basename "$0") <number>" >&2
  exit 2
fi
LC_ALL=C awk -v n="$1" 'BEGIN { printf "%s L = %.2f gal\n", n, n * 0.264172 }'
