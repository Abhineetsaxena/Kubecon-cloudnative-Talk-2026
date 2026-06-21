#!/bin/bash
# Compare Demo 1 (Docker/runc) vs Demo 2 (WasmEdge/crun)

extract() {
  grep -oP "$2"' time\s*=\s*\K[0-9.]+' "$1" | head -1
}

L1=$(extract ~/demo1.log "load")
T1=$(extract ~/demo1.log "total")
E1=$(grep "eval time" ~/demo1.log | grep -v "prompt eval" | grep -oP '[0-9.]+(?=\s*tokens per second)')
MEM1=$(cut -f1 ~/demo1_resources.log)
CPU1=$(cut -f2 ~/demo1_resources.log)

L2=$(extract ~/demo2.log "load")
T2=$(extract ~/demo2.log "total")
E2=$(grep "eval time" ~/demo2.log | grep -v "prompt eval" | grep -oP '[0-9.]+(?=\s*tokens per second)')
MEM2=$(cut -f1 ~/demo2_resources.log)
CPU2=$(cut -f2 ~/demo2_resources.log)

S1=$(docker images ghcr.io/ggml-org/llama.cpp:light --format "{{.Size}}")
S2=$(docker images wasm-llama-demo:latest --format "{{.Size}}")

printf "\n%-22s %-20s %-20s\n" "METRIC" "DOCKER (runc)" "WASMEDGE (crun)"
printf "%-22s %-20s %-20s\n" "----------------------" "--------------------" "--------------------"
printf "%-22s %-20s %-20s\n" "Image size"       "$S1"    "$S2"
printf "%-22s %-20s %-20s\n" "Load time (ms)"   "$L1"    "$L2"
printf "%-22s %-20s %-20s\n" "Eval speed (t/s)" "$E1"    "$E2"
printf "%-22s %-20s %-20s\n" "Total time (ms)"  "$T1"    "$T2"
printf "%-22s %-20s %-20s\n" "Memory usage"     "$MEM1"  "$MEM2"
printf "%-22s %-20s %-20s\n" "CPU usage"        "$CPU1"  "$CPU2"
echo ""
