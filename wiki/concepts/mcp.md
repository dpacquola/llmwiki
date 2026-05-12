---
title: Model Context Protocol (MCP)
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [protocol, ai, agents, tool-use, llm]
sources: [qmd-search-engine]
---

## Definition

The Model Context Protocol (MCP) is an open protocol for connecting LLM-based applications (agents, IDEs, chatbots) to external tools, data sources, and services. It provides a standardized interface — similar to how USB standardizes peripheral connections.

## Architecture

- **MCP Server**: exposes tools, resources, and prompts via stdio or HTTP transport
- **MCP Client** (Host): connects to servers, discovers capabilities, invokes tools

## Relevance

[[qmd]] implements an MCP server that exposes search tools (`query`, `get`, `multi_get`, `status`), enabling LLM agents to search knowledge bases directly.

## Sources

- [[qmd-search-engine]]
