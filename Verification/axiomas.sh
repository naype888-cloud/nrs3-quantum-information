#!/usr/bin/env bash
# Compile les huit modules et imprime les axiomes de chaque théorème (Mathlib v4.35.0 requis).
# Usage : depuis un projet Lake qui dépend de Mathlib v4.35.0 : bash Verification/axiomas.sh
set -euo pipefail
cd "$(dirname "$0")/.."
OUT="$(mktemp -d)"
mkdir -p "$OUT/NRS3QuantumInformation/Golab"
for m in CutCost BitErasure HorizonCost CoherenceConstant BitThreshold Golab/Hexagon Golab/OrbitStability GolabGate; do
  lake env lean -o "$OUT/NRS3QuantumInformation/$m.olean" "NRS3QuantumInformation/$m.lean" 2>/dev/null || {
    lake env lean -o "$OUT/NRS3QuantumInformation/$m.olean" "NRS3QuantumInformation/$m.lean"; }
done
lake env lean -o "$OUT/NRS3QuantumInformation.olean" NRS3QuantumInformation.lean >/dev/null
LEAN_PATH="$(lake env printenv LEAN_PATH):$OUT" lake env lean Verification/Axioms.lean | tee "$OUT/axiomas.txt"
if grep -q "sorryAx" "$OUT/axiomas.txt"; then echo "ÉCHEC : sorryAx"; exit 1; fi
echo "OK : $(grep -c 'depends on axioms' "$OUT/axiomas.txt") théorèmes, aucun sorryAx."
