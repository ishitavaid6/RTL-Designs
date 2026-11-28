#!/usr/bin/env bash
# Compile and run every design's testbench with Icarus Verilog.
# These testbenches print values for waveform/console inspection; this
# script checks that each one compiles cleanly and runs to $finish.
set -u
cd "$(dirname "$0")/.."
mkdir -p sim/out
fail=0
for d in 0*_*/; do
  d=${d%/}
  src=$(ls "$d"/*.v 2>/dev/null) || continue
  printf '%-22s ' "$d"
  if ! iverilog -g2012 -o "sim/out/$d.vvp" $src 2> "sim/out/$d.compile.log"; then
    echo "COMPILE ERROR (see sim/out/$d.compile.log)"; fail=1; continue
  fi
  if timeout 60 vvp -n "sim/out/$d.vvp" > "sim/out/$d.log" && grep -q '\$finish' "sim/out/$d.log"; then
    echo "ok"
  else
    echo "DID NOT FINISH"; fail=1
  fi
done
[ $fail -eq 0 ] && echo "ALL DESIGNS COMPILE AND RUN" || { echo "FAILURES"; exit 1; }
