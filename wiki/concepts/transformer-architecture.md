---
title: Transformer Architecture
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [deep-learning, nlp, attention, llm]
sources: [attention-is-all-you-need]
---

## Definition

A neural network architecture based solely on attention mechanisms, introduced in "Attention Is All You Need" (Vaswani et al., 2017). Replaced RNNs/LSTMs as the dominant sequence modeling approach.

## Architecture

- **Encoder**: N=6 identical layers, each with multi-head self-attention + position-wise FFN, residual connections + layer norm
- **Decoder**: N=6 identical layers, same as encoder plus cross-attention over encoder output + masked self-attention
- **d_model** = 512 (base), 1024 (big)
- **d_ff** = 2048 (base), 4096 (big)
- **h** = 8 attention heads
- **d_k = d_v** = 64

### Key Components

- **Scaled Dot-Product Attention**: `Attention(Q,K,V) = softmax(QK^T / sqrt(d_k)) V`
- **Multi-Head Attention**: h parallel attention heads allow joint attention to different representation subspaces
- **Positional Encoding**: sinusoidal functions added to input embeddings — no recurrence needed
- **Residual connections + LayerNorm**: enable training deep networks

## Advantages over RNNs

| Property | Transformer | RNN |
|---|---|---|
| Sequential operations | O(1) | O(n) |
| Path length (long-range) | O(1) | O(n) |
| Parallelization | Full | None per-sequence |

## Impact

- Foundation of BERT, GPT, T5, and virtually all modern LLMs (enabling [[ai-assisted-programming]])
- Extended to vision (ViT), audio (SpeechTransformer), multimodal
- Enables scaling to billions of parameters via parallel training
- The KV cache bottleneck (addressed by [[vector-quantization]]) is a direct consequence of the auto-regressive decoder

## Sources

- [[attention-is-all-you-need]]
