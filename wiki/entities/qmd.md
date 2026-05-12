---
title: qmd
type: entity
created: 2026-05-12
updated: 2026-05-12
tags: [search, cli, mcp, local-llm, markdown]
sources: [qmd-search-engine]
---

## Summary

qmd is a hybrid CLI search engine for markdown files with local LLM support, created by [[tobi]]. Combines BM25 (FTS5), vector semantic search, and LLM re-ranking — all running locally via node-llama-cpp.

## Key Details

- Three search modes: `search` (BM25), `vsearch` (vector), `query` (hybrid + reranking)
- Reference implementation of [[hybrid-search]] with position-aware blending
- MCP server integration for agentic workflows
- Smart chunking with AST-aware parsing via tree-sitter
- Index stored in SQLite with FTS5 + sqlite-vec

## Sources

- [[qmd-search-engine]]
