---
title: "Attention Is All You Need"
type: source
created: 2026-05-12
updated: 2026-05-12
tags: [transformer, attention, deep-learning, nlp, machine-translation]
author: Ashish Vaswani, Noam Shazeer, Niki Parmar, Jakob Uszkoreit, Llion Jones, Aidan N. Gomez, Łukasz Kaiser, Illia Polosukhin
source-url: https://arxiv.org/abs/1706.03762
year: 2017
venue: NIPS 2017 (now NeurIPS)
---

## Key Points

- Proposes the **Transformer** architecture, the first sequence transduction model based entirely on attention mechanisms, dispensing with recurrence and convolutions entirely.
- **Architecture**: encoder-decoder with N=6 layers each. Each layer has multi-head self-attention + position-wise feed-forward network, with residual connections and layer normalization.
- **Scaled Dot-Product Attention**: `Attention(Q,K,V) = softmax(QK^T / sqrt(d_k)) V`. The scaling factor `1/sqrt(d_k)` prevents dot products from growing large in magnitude, which would push softmax into low-gradient regions.
- **Multi-Head Attention**: h=8 parallel attention heads (d_k = d_v = d_model/h = 64). Allows model to attend to information from different representation subspaces at different positions.
- **Positional Encoding**: sinusoidal functions of different frequencies — allows model to use order of sequence without recurrence. Sinusoidal variant allows extrapolation to longer sequences than seen during training.
- **Three uses of attention**: encoder-decoder attention (decoder attends to encoder), encoder self-attention, decoder masked self-attention (prevents leftward information flow for auto-regressive property).
- Achieves **28.4 BLEU** on WMT 2014 EN-DE (best existing was 26.3 with ensembles), **41.8 BLEU** on EN-FR.
- Trained on 8 P100 GPUs — base model in 12 hours, big model in 3.5 days.
- Generalizes to English constituency parsing, outperforming all previously reported models except RNN Grammar.
- Code released as part of tensor2tensor.

## Why It Matters

The Transformer replaced RNNs/LSTMs as the dominant architecture in NLP, and later extended to vision, audio, and multimodal. It's the foundation of BERT, GPT, and virtually all modern LLMs — including the models discussed in [[anti-ai-hype-antirez]] and used by [[qmd-search-engine]].

## Notable Quote

> "We propose a new simple network architecture, the Transformer, based solely on attention mechanisms, dispensing with recurrence and convolutions entirely."

## Connections

- [[transformer-architecture]] — core concept
- [[attention-mechanism]] — key innovation
- [[google-research]] — authors from Google Brain and Google Research
- [[vector-quantization]] — TurboQuant optimizes KV cache attention in transformers
- [[ashish-vaswani]] — lead author, co-designed and implemented first Transformer
- [[noam-shazeer]] — co-author, proposed multi-head attention
- [[hybrid-search]] — qmd uses transformer-based embedding models

## Notes

This paper is the foundation of the modern AI boom. The critical insight was that attention alone (without RNNs) is sufficient for sequence modeling — and it's vastly more parallelizable. Every LLM described in the other sources in this wiki traces back here.
