#!/usr/bin/env bash
# mul.sh: prints the product of its two integer arguments.
[[ $# -eq 2 && $1 =~ ^-?[0-9]+$ && $2 =~ ^-?[0-9]+$ ]] || { echo "usage: mul.sh INT INT" >&2; exit 2; }
echo $(( $1 * $2 ))
