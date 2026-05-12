---
title: Hybrid Search
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [search, bm25, vector-search, reranking]
sources: [qmd-search-engine]
---

## Definition

A search architecture that combines multiple retrieval methods — typically BM25 (keyword/full-text) and vector (semantic) search — fused via RRF (Reciprocal Rank Fusion) and optionally refined with LLM re-ranking.

## QMD Architecture (reference implementation)

Query expansion → 3 sub-queries × 2 backends (BM25 + vector) = 6 parallel searches → RRF fusion → top 30 → LLM reranking → position-aware blend.

### Position-Aware Blending

- Rank 1-3: 75% RRF / 25% reranker (preserve exact matches)
- Rank 4-10: 60% RRF / 40% reranker
- Rank 11+: 40% RRF / 60% reranker (trust reranker more)

### Why This Works

Pure RRF can dilute exact matches when expanded queries drift. The top-rank bonus preserves documents that score #1 for the original query. The position-aware blend prevents the reranker from destroying high-confidence retrieval results.

## Applications

- [[llm-wiki]] wiki search as the wiki grows beyond index.md scale
- Agentic workflows (LLMs searching their own knowledge bases)
- RAG systems

## Tools

- [[qmd]] — reference implementation with CLI + MCP server + SDK
- Three local GGUF models: embedding (300MB), reranker (640MB), query expansion (1.1GB)

## Sources

- [[qmd-search-engine]]
