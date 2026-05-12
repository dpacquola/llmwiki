---
title: Software Reimplementation
type: concept
created: 2026-05-12
updated: 2026-05-12
tags: [copyright, open-source, law, ai]
sources: [gnu-ai-reimplementations-antirez]
---

## Definition

Building a new implementation of an existing software system that reproduces its behavior without copying its source code. Legally distinct from forking because it uses clean-room or independent creation rather than copying protected expressions.

## Key Tenets

- **Copyright protects expression, not ideas**: the specific code (variable names, structure, exact mechanics) is protected. The behavior, algorithms, and ideas are not.
- **Reimplementation is lawful** if not cut-and-paste or mechanically translated.
- **Clean-room implementation** is an "optimization for litigation" ([[antirez]]) but not legally required — exposure to original code is fine if used only for understanding ideas and behavior.
- **Stallman approach**: reimplement + add value (faster, more features, more modular). This serves both legal protection and product quality.

## Historical Precedents

- **GNU project** (1980s-90s): reimplemented UNIX userspace with novel design choices
- **Linux kernel**: Linus wrote it from Minix exposure + UNIX familiarity — no copyright issues
- **Wine**: Windows API reimplementation
- **ReactOS**: Windows NT reimplementation

## AI Era

[[ai-assisted-programming]] makes reimplementation drastically cheaper (hours instead of months). Two approaches:
1. Specification → reimplementation: describe the system, have LLM rebuild it with novel design
2. Source-aware reimplementation: provide original code and instruct LLM to produce a completely different implementation

antirez argues LLMs produce "organic" code with errors, design changes, and steering — not mechanical copies, so the "uncompressed copy" criticism is false.

## Sources

- [[gnu-ai-reimplementations-antirez]]
