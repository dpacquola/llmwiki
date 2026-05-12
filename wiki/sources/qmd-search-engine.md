---
title: "qmd — mini CLI search engine for markdown"
type: source
created: 2026-05-12
updated: 2026-05-12
tags: [search, bm25, vector-search, reranking, mcp, cli, local-llm]
author: tobi
source-url: https://github.com/tobi/qmd
year: 2026
---

## Key Points

- QMD is an on-device hybrid search engine for markdown files: combines BM25 (FTS5), vector semantic search, and LLM re-ranking — all local via node-llama-cpp with GGUF models.
- Three search modes: `search` (BM25 only), `vsearch` (vector only), `query` (hybrid + reranking, best quality).
- Query expansion: original query (×2 weight) + 1 LLM-generated variant → 3 sub-queries × 2 backends = 6 parallel searches → RRF fusion → top 30 → LLM reranking → position-aware blend.
- Position-aware blending: top 1-3 get 75% RRF / 25% reranker (preserve exact matches), deeper ranks trust reranker more.
- Context system: hierarchical metadata that improves relevance and is returned with results — key feature for LLM agents.
- MCP server integration: stdio or HTTP transport, exposes query/get/multi_get/status tools.
- SDK library usage via `createStore()` — create, search, embed, manage collections programmatically.
- Three local GGUF models: embedding (300MB), reranker (640MB), query expansion (1.1GB) — auto-downloaded.
- Smart chunking: scoring algorithm finds natural break points (headings, code fences, paragraphs), with AST-aware chunking for code files via tree-sitter.
- Index stored in SQLite with FTS5 + sqlite-vec.

## Notable Quotes

> "An on-device search engine for everything you need to remember."

## Connections

- [[tobi]] — author/creator
- [[hybrid-search]] — core architecture (BM25 + vector + reranker)
- [[mcp]] — MCP server integration
- [[local-llm-inference]] — uses node-llama-cpp with local GGUF models
- [[llm-wiki]] — directly applicable as search tool for this wiki

## Notes

QMD is purpose-built for exactly this wiki pattern. It solves the search problem as the wiki grows beyond what index.md can handle. The --json, --files, and MCP output formats are designed for agentic consumption.
