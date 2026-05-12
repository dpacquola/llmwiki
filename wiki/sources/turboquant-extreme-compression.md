---
title: "TurboQuant: Redefining AI efficiency with extreme compression"
type: source
created: 2026-05-12
updated: 2026-05-12
tags: [quantization, kv-cache, vector-search, compression, llm-efficiency]
author: Google Research (Amir Zandieh, Vahab Mirrokni et al.)
source-url: https://research.google/blog/turboquant-redefining-ai-efficiency-with-extreme-compression/
year: 2026
---

## Key Points

- Introduces three theoretically grounded quantization algorithms: **TurboQuant**, **QJL** (Quantized Johnson-Lindenstrauss), and **PolarQuant**.
- **TurboQuant** (ICLR 2026) is a two-stage compression method:
  1. PolarQuant randomly rotates data vectors and applies standard quantizer to each part — captures main signal.
  2. QJL uses 1 residual bit as mathematical error-checker to eliminate bias in attention scores.
- **PolarQuant** (AISTATS 2026): converts Cartesian coordinates to polar coordinates — eliminates memory overhead of quantization constants by mapping data onto a fixed circular grid.
- **QJL** (AAAI 2025): 1-bit quantizer using Johnson-Lindenstrauss Transform — zero memory overhead, preserves distances between data points.
- Results: KV cache quantized to **3 bits** with zero accuracy loss, up to **8x performance increase** over 32-bit unquantized keys on H100 GPUs.
- Tested on LongBench, Needle In A Haystack, ZeroSCROLLS, RULER, L-Eval using Gemma and Mistral models.
- Also evaluated for high-dimensional vector search — consistently beats PQ and RabbiQ baselines on GloVe dataset recall.
- Provably efficient — operates near theoretical lower bounds.

## Connections

- [[vector-quantization]] — core technique
- [[google-research]] — institution
- [[hybrid-search]] — vector search applications
- KV cache compression, attention mechanism

## Notes

Important milestone in practical LLM deployment. The 3-bit KV cache with zero loss is remarkable — it directly addresses the memory bottleneck for long-context inference. The theoretical grounding (near lower bounds) distinguishes this from heuristic quantization methods. Directly relevant to anyone running LLMs locally (like qmd).
