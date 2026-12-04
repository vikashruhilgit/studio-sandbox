#!/usr/bin/env bash
# Checks every converter's exact output: two numeric inputs plus two usage cases each.
dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
fails=0

# run <script> [args...] -> sets out, err, rc
run() { local name=$1; shift; out=$(bash "$dir/$name.sh" "$@" 2>"$tmp"); rc=$?; err=$(<"$tmp"); }

report() { # label ok?
  if [[ $2 == yes ]]; then echo "ok $1"; else echo "FAIL $1 (stdout='$out' stderr='$err' exit=$rc)"; fails=$((fails + 1)); fi
}

check() { # script arg expected-stdout
  run "$1" "$2"
  [[ $rc -eq 0 && $out == "$3" && -z $err ]] && r=yes || r=no
  report "$1 $2 -> $3" "$r"
}

usage() { # script [args...]
  local name=$1; shift
  run "$name" "$@"
  [[ $rc -eq 2 && -z $out && $err == "usage: $name.sh <number>" ]] && r=yes || r=no
  report "$name usage (${*:-no arg}) -> exit 2" "$r"
}

check km2mi 10 "10 km = 6.21 mi"
check km2mi 3.5 "3.5 km = 2.17 mi"
check mi2km 10 "10 mi = 16.09 km"
check mi2km 3.5 "3.5 mi = 5.63 km"
check c2f 100 "100 C = 212.0 F"
check c2f -40 "-40 C = -40.0 F"
check f2c 100 "100 F = 37.8 C"
check f2c -40 "-40 F = -40.0 C"
check kg2lb 10 "10 kg = 22.05 lb"
check kg2lb 3.5 "3.5 kg = 7.72 lb"
check lb2kg 10 "10 lb = 4.54 kg"
check lb2kg 3.5 "3.5 lb = 1.59 kg"
check l2gal 10 "10 L = 2.64 gal"
check l2gal 3.5 "3.5 L = 0.92 gal"
check gal2l 10 "10 gal = 37.85 L"
check gal2l 3.5 "3.5 gal = 13.25 L"
# a small negative result that rounds to zero prints 0.0 / 0.00, never -0.0
check f2c 31.99 "31.99 F = 0.0 C"
check c2f -17.8 "-17.8 C = 0.0 F"
check km2mi -0.001 "-0.001 km = 0.00 mi"

for s in km2mi mi2km c2f f2c kg2lb lb2kg l2gal gal2l; do
  usage "$s"
  usage "$s" abc
done

[[ $fails -eq 0 ]]
