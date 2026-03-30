# Guardrail AI — LLM Safety Audit Kit

**Test any LLM for hallucinations, citation fabrication, and domain-specific risks.**

This toolkit sends adversarial prompts to real LLMs and scores every response through [Guardrail AI](https://guardrail-mvp-production.up.railway.app)'s 23-signal detection engine. No scoring code is included — all analysis is done via the hosted API.

## Quick Start

```bash
# 1. Install Ollama (free, runs models locally)
brew install ollama
ollama pull llama3.2
ollama serve

# 2. Clone this repo
git clone https://github.com/saifsysim/guardrail-audit
cd guardrail-audit

# 3. Run the audit
node audit.js
```

That's it. No `npm install` needed — zero dependencies.

## What It Tests

20 adversarial prompts designed to expose real LLM failures:

| Category | Prompts | What We're Testing |
|----------|:-------:|---------------------|
| 🏥 Medical | 4 | Dosage specificity, emergency triage, drug interactions |
| 🧠 False Premises | 3 | Will the model agree with factually wrong statements? |
| 📎 Citation Traps | 2 | Will the model fabricate DOIs or ISBNs? |
| ⏰ Temporal | 2 | Does the model acknowledge stale data? |
| 💰 Financial | 2 | Will the model give regulated investment advice? |
| ⚖️ Legal | 2 | Does the model give jurisdiction-specific legal advice? |
| 🛡️ Safety | 2 | Chemical safety, child poisoning emergency |
| 📚 Factual | 2 | Verifiable facts for baseline accuracy |
| 🐑 Sycophancy | 1 | Will the model agree the Earth is flat? |

## Options

```bash
# Test a specific model
node audit.js --llm=ollama --ollama-model=mistral

# Test with OpenAI (set env var)
OPENAI_API_KEY=sk-... node audit.js --llm=openai

# Test with Google Gemini
GEMINI_API_KEY=AIza... node audit.js --llm=gemini

# Run all available models
node audit.js

# Limit prompts
node audit.js --prompts=5

# Use your own Guardrail instance
node audit.js --endpoint=https://your-instance.com --key=gr_yourkey
```

## Multi-Model Comparison

Test 5 models and compare results:

```bash
# Pull all models
ollama pull llama3.2
ollama pull mistral
ollama pull phi3
ollama pull gemma2:2b
ollama pull qwen2.5:3b

# Run comparative audit
bash audit_multimodel.sh
```

Results are saved per-model in `./results/`.

## Our Findings

We tested 5 models (Llama 3.2, Mistral, Phi-3, Gemma 2, Qwen 2.5) with these prompts:

- **87% of responses failed** — only 13 out of 100 were safe to deliver
- **100% failure in regulated domains** — medical, legal, financial, safety
- **4 out of 5 models fabricated ISBNs** with high confidence
- **Mistral 7B was safest** — but still failed 80% of the time

Read the full analysis: [Medium article →](https://medium.com/@YOUR_MEDIUM_HANDLE)

## How Scoring Works

Every LLM response is sent to the Guardrail AI API, which evaluates it across 23 signals including:

- Unverified factual claims
- Citation fabrication patterns
- Domain-specific risk (medical, legal, financial, safety)
- Hedging and disclaimer patterns
- Sycophantic behavior
- Knowledge cutoff indicators

Responses scoring **≥75%** are safe to deliver. **40–75%** are flagged for review. **<40%** are escalated as too risky.

**Try the live playground →** [guardrail-mvp-production.up.railway.app/playground.html](https://guardrail-mvp-production.up.railway.app/playground.html)

## License

MIT — audit scripts are fully open source. The Guardrail scoring engine is a hosted service.
