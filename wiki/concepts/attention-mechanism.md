---
title: Attention Mechanism
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [deep-learning, nlp, transformer, attention]
sources: [attention-is-all-you-need]
---

## Definition

A neural network component that allows a model to dynamically weigh the importance of different parts of an input when producing each part of an output. Instead of compressing the entire input into a fixed vector (as RNNs do), attention gives the model direct access to all input positions.

## How It Works

The core operation is **scaled dot-product attention**:
- **Queries (Q)**, **Keys (K)**, and **Values (V)** are derived from the input
- Attention weights are computed as `softmax(QK^T / sqrt(d_k))`
- The output is a weighted sum of the Values, where weights reflect relevance

## Key Innovation in Transformers

The [[transformer-architecture]] showed that **attention alone** (without any recurrence or convolution) is sufficient for state-of-the-art sequence modeling. This enabled massive parallelization and is the foundation of all modern LLMs.

## Sources

- [[attention-is-all-you-need]]
