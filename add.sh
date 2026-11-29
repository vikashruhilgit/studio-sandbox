#!/usr/bin/env bash
# add.sh: prints the sum of its two integer arguments.
if [ "$#" -ne 2 ] || ! [[ "$1" =~ ^-?[0-9]+$ ]] || ! [[ "$2" =~ ^-?[0-9]+$ ]]; then
  echo "usage: add.sh <int> <int>" >&2
  exit 2
fi
echo "$(( $1 + $2 ))"
