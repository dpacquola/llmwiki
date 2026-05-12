---
title: Vector Quantization
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [compression, quantization, ai, llm-efficiency]
sources: [turboquant-extreme-compression]
---

## Definition

A compression technique that reduces the size of high-dimensional vectors by mapping continuous values to a smaller discrete set of symbols. Critical for two AI tasks: KV cache compression and vector search.

## Key Problem: Memory Overhead

Traditional vector quantization requires calculating and storing quantization constants for each data block in full precision — adding 1-2 extra bits per number, partially defeating the purpose.

## Key Algorithms

### TurboQuant (Google Research, ICLR 2026)
Two-stage zero-loss compression:
1. **PolarQuant** stage: random rotation + standard quantization (captures main signal)
2. **QJL** stage: 1-bit residual error correction (eliminates bias in attention scores)
- Achieves 3-bit KV cache with zero accuracy loss
- Up to 8x speedup over 32-bit on H100 GPUs

### PolarQuant (AISTATS 2026)
Converts Cartesian coordinates to polar coordinates. Eliminates quantization constant overhead by mapping data onto a fixed circular grid where boundaries are known.

### QJL — Quantized Johnson-Lindenstrauss (AAAI 2025)
1-bit quantizer using Johnson-Lindenstrauss Transform. Zero memory overhead. Preserves distances between data points. Uses special estimator balancing high-precision query with low-precision data.

## Applications

- **KV cache compression**: reduces memory bottleneck for long-context LLM inference (key optimization for [[transformer-architecture]])
- **Vector search**: faster similarity lookups in high-dimensional spaces
- **On-device LLM deployment**: smaller memory footprint for local models

## Sources

- [[turboquant-extreme-compression]]
