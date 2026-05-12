---
title: AI-Assisted Programming
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [ai, programming, llm, coding-agents]
sources: [anti-ai-hype-antirez, gnu-ai-reimplementations-antirez]
---

## Definition

The practice of using LLMs (large language models) to write, modify, or review code under human direction. Ranges from autocomplete (Copilot) to autonomous coding agents (Claude Code, Codex).

## Key Tenets

- **Shift from writing to directing**: the programmer's value moves from manual coding to understanding what to build and communicating it clearly
- **Multiplicative effect**: LLMs can complete in hours what took weeks (antirez's examples: C BERT library in 5 min, Redis Streams in 20 min)
- **Best for isolated, textually-representable tasks**: system programming particularly apt (minimal dependencies, clear specs)
- **Requires new skill**: ability to form a clear mental model of the problem and communicate it to the LLM

## Relationship to [[software-reimplementation]]

AI-assisted programming makes reimplementation drastically cheaper. [[antirez]] argues this is analogous to GNU's UNIX reimplementation — same process, orders of magnitude faster.

## Evolution

- 2023-2024: autocomplete, basic chat-based coding
- 2024-2025: agentic coding (Claude Code, Codex) — can iterate, test, debug autonomously
- antirez (2026): "writing code is no longer needed for the most part"

## Sources

- [[anti-ai-hype-antirez]]
- [[gnu-ai-reimplementations-antirez]]
