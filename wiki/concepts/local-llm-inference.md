---
title: Local LLM Inference
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [llm, inference, on-device, privacy, gguf]
sources: [qmd-search-engine]
---

## Definition

Running large language models on local hardware (personal computers, laptops, edge devices) rather than sending data to cloud APIs. Enabled by model compression techniques like quantization, smaller architectures, and optimized inference runtimes.

## Key Enablers

- **GGUF format**: binary format for efficient LLM inference on consumer hardware
- **Quantization**: reducing model precision (e.g., 4-bit, 3-bit) via techniques like [[vector-quantization]]
- **Runtimes**: llama.cpp, node-llama-cpp, MLX, TensorFlow Lite

## Relevance

[[qmd]] uses three local GGUF models (embedding 300MB, reranker 640MB, query expansion 1.1GB) via node-llama-cpp — all running on-device with no cloud dependency.

## Sources

- [[qmd-search-engine]]
