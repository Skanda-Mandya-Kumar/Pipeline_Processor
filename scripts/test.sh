#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build
for t in alu hazard forward immediate load_extend store_mask; do
  iverilog -g2005 -s tb_$t -o build/$t rtl/*.v tb/tb_$t.v
  vvp build/$t
done
iverilog -g2005 -s tb_pipeline -o build/pipeline rtl/*.v tb/tb_pipeline.v
run(){ local p=$1; shift; vvp build/pipeline +program=benchmarks/$p.hex "$@"; }
run forward +rd=3 +expected=11
run load_use +rd=4 +expected=54 +stalls=1
run branch +rd=1 +expected=0 +flushes=4
run flush +rd=2 +expected=7 +flushes=1 +check_mem=1
run jump +rd=1 +expected=4 +flushes=1
run subword +rd=3 +expected=ffffffff
run subword +rd=4 +expected=ff
run illegal +fault=1
run misaligned +fault=1
run x0 +rd=0 +expected=0
