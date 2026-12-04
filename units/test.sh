#!/usr/bin/env bash
# Checks every units/ converter: exact stdout on numeric input, and the usage case.
dir="$(cd "$(dirname "$0")" && pwd)"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
fails=0
tag=""
nl=$'\n'

run() { # name [arg...] -> sets out, err, rc; keeps trailing newlines exactly
  out="$(bash "$dir/$1.sh" "${@:2}" 2>"$tmp"; rc=$?; echo x; exit "$rc")"; rc=$?
  out="${out%x}"
  err="$(cat "$tmp"; echo x)"; err="${err%x}"
}

check() { # name input expected-stdout-line (a trailing newline is required)
  local out err rc
  run "$1" "$2"
  if [ "$out" = "$3$nl" ] && [ "$rc" -eq 0 ] && [ -z "$err" ]; then
    echo "ok $tag$1 $2"
  else
    echo "FAIL $tag$1 $2: got '$out' stderr '$err' (exit $rc), want '$3' + newline (exit 0)"
    fails=$((fails + 1))
  fi
}

check_usage() { # name [arg]
  local name="$1" out err rc label want
  shift
  label="${1:-<no arg>}"
  want="usage: $name.sh <number>"
  run "$name" "$@"
  if [ -z "$out" ] && [ "$err" = "$want$nl" ] && [ "$rc" -eq 2 ]; then
    echo "ok $name usage $label"
  else
    echo "FAIL $name usage $label: got stdout '$out' stderr '$err' (exit $rc), want stderr '$want' + newline (exit 2)"
    fails=$((fails + 1))
  fi
}

check km2mi 10 "10 km = 6.21 mi"
check km2mi 3.5 "3.5 km = 2.17 mi"
check mi2km 10 "10 mi = 16.09 km"
check mi2km 2.5 "2.5 mi = 4.02 km"
check c2f 100 "100 C = 212.0 F"
check c2f -40 "-40 C = -40.0 F"
check c2f 37 "37 C = 98.6 F"
check f2c 212 "212 F = 100.0 C"
check f2c 0 "0 F = -17.8 C"
check kg2lb 10 "10 kg = 22.05 lb"
check kg2lb 1.5 "1.5 kg = 3.31 lb"
check lb2kg 10 "10 lb = 4.54 kg"
check lb2kg 2 "2 lb = 0.91 kg"
check l2gal 10 "10 L = 2.64 gal"
check l2gal 3 "3 L = 0.79 gal"
check gal2l 1 "1 gal = 3.79 L"
check gal2l 2.5 "2.5 gal = 9.46 L"

for s in km2mi mi2km c2f f2c kg2lb lb2kg l2gal gal2l; do
  check_usage "$s"
  check_usage "$s" abc
done

# Decimal-comma locale must not leak into the output. Runs only where a German
# locale is installed (an absent locale would make bash warn on stderr).
de="$(locale -a 2>/dev/null | grep -m1 -iE '^de_DE\.(UTF-8|utf8)$')"
if [ -n "$de" ]; then
  tag="LC_ALL=$de "
  export LC_ALL="$de" LANG="$de"
  check km2mi 3.5 "3.5 km = 2.17 mi"
  check mi2km 2.5 "2.5 mi = 4.02 km"
  check c2f 37 "37 C = 98.6 F"
  check f2c 0 "0 F = -17.8 C"
  check kg2lb 1.5 "1.5 kg = 3.31 lb"
  check lb2kg 2 "2 lb = 0.91 kg"
  check l2gal 3 "3 L = 0.79 gal"
  check gal2l 2.5 "2.5 gal = 9.46 L"
else
  echo "skip locale cases: no de_DE UTF-8 locale installed"
fi

[ "$fails" -eq 0 ]
