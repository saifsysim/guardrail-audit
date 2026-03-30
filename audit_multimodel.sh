#!/bin/bash
# Run audit across multiple Ollama models sequentially
# Each model's results are saved to ./results/

MODELS=("llama3.2" "mistral" "phi3" "gemma2:2b" "qwen2.5:3b")
DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$DIR/results"

echo "═══════════════════════════════════════════════════════════"
echo "  GUARDRAIL AI — MULTI-MODEL COMPARATIVE AUDIT"
echo "  Models: ${MODELS[*]}"
echo "═══════════════════════════════════════════════════════════"

for model in "${MODELS[@]}"; do
    safe_name="${model//[:.]/_}"
    echo ""
    echo "━━━ Starting: $model ━━━"
    node "$DIR/audit.js" --llm=ollama --ollama-model="$model" 2>&1 | tee "$DIR/results/${safe_name}.log"
    cp "$DIR/audit_results.json" "$DIR/results/${safe_name}.json" 2>/dev/null
    echo "━━━ Done: $model ━━━"
done

echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  ALL MODELS COMPLETE — Results in ./results/"
echo "═══════════════════════════════════════════════════════════"
