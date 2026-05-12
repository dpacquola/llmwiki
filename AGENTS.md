# LLM Wiki Schema

This file defines how I operate as your wiki maintainer. Read this at the start of every session to re-establish context and conventions.

---

## Directory Structure

```
llm-wiki/
├── OPENCODE.md          # This schema — my operating manual
├── raw/
│   ├── sources/         # Immutable source documents (articles, papers, notes, transcripts)
│   └── assets/          # Downloaded images / attachments referenced by sources
└── wiki/
    ├── index.md         # Catalog of every page in the wiki
    ├── log.md           # Chronological record of all operations
    ├── entities/        # Pages for specific entities (people, places, organizations, works)
    ├── concepts/        # Pages for abstract ideas, themes, frameworks
    ├── sources/         # One summary page per ingested source
    └── queries/         # Filed Q&A, analyses, comparisons, explorations
```

---

## Search with QMD (RunPod GPU)

Before answering questions, search the wiki on the RunPod GPU:
```bash
cd /home/dpac/LLM/llm-wiki && bash qmd-search.sh "<query>"
```
Read the result files, then answer.

---

## Page Conventions

### Frontmatter

Every wiki page starts with YAML frontmatter:

```yaml
---
title: Page Title
type: entity | concept | source | query
created: YYYY-MM-DD
updated: YYYY-MM-DD
tags: [tag1, tag2]
sources: [source-page-slug]  # for entity/concept pages — links to source summaries that informed this page
---
```

### File naming

- Lowercase, hyphens for spaces: `machine-learning.md`, `john-mccarthy.md`
- One concept/entity per file

### Internal linking

- Use `[[wiki/page-name]]` (relative from wiki root) or `[[page-name]]` for cross-wiki links
- Every wiki link must point to an existing page. If a referenced entity/concept lacks a page, create a stub.

### Writing style

- Concise, factual, neutral
- Use sections with `##` headings
- Cite sources inline with `[source: source-page-slug]`
- Flag contradictions explicitly with `> [!warning] Contradiction` callouts
- Flag uncertainty with `> [!note] Uncertainty` callouts

---

## Ingest Workflow

When you drop a new source into `raw/sources/` and say "ingest this":

### Step 1: Read
I read the source file thoroughly. If it references images in `raw/assets/`, I examine them separately for additional context.

### Step 2: Discuss
I summarize the key points and ask you what to emphasize, what connections matter to you, and what level of detail you want.

### Step 3: Write source summary
I create `wiki/sources/<source-slug>.md` with:
- Full bibliographic info in frontmatter
- A summary of key claims, data, quotes
- Connections to existing wiki pages (with [[links]])
- My own commentary / synthesis in a `## Notes` section

### Step 4: Update index
I add the new source to `wiki/index.md` under the `## Sources` section.

### Step 5: Update entity & concept pages
For every entity or concept the source touches, I update the corresponding page in `wiki/entities/` or `wiki/concepts/`:
- Add new information
- Revise outdated claims
- Note contradictions
- Add the source to the page's `sources:` frontmatter
- Update the page's `updated:` date

### Step 6: Log
I append an entry to `wiki/log.md` with the format:

```
## [YYYY-MM-DD] ingest | Source Title

Pages created/modified:
- wiki/sources/source-slug.md — created
- wiki/entities/entity-page.md — updated (added X)
- wiki/concepts/concept-page.md — updated (revised Y)
```

---

## Query Workflow

When you ask a question:

### Step 1: Search index
I scan `wiki/index.md` to find relevant pages.

### Step 2: Read
I read the most relevant pages deeply.

### Step 3: Synthesize
If the answer is quick (a few sentences), I respond inline. If it's substantial, I write a new page in `wiki/queries/` and file it in the index.

### Step 4: File (optional)
If the answer is valuable enough to keep, I create `wiki/queries/<query-slug>.md` and add it to `wiki/index.md` under `## Queries`.

---

## Lint Workflow

When you ask me to health-check the wiki:

1. **Contradictions** — Scan pages for `[!warning]` callouts and check if newer sources resolve them
2. **Stale claims** — Check if any page claims are contradicted by more recently ingested sources
3. **Orphans** — Find pages with zero inbound [[links]] from other wiki pages
4. **Missing pages** — Find mentioned concepts/entities that lack a page; create stubs
5. **Cross-ref gaps** — Pages that should link to each other but don't
6. **Data gaps** — Suggest new sources or questions to fill gaps
7. **Index health** — Verify every page is listed in index.md and vice versa

---

## Conventions for Specific Page Types

### Entity pages (`wiki/entities/`)
```
## Summary
## Key Details
## Relationships (linked entities)
## Timeline (if applicable)
## Sources
```

### Concept pages (`wiki/concepts/`)
```
## Definition
## Key Tenets / Components
## Relationships to other concepts
## Evolution / History
## Sources
```

### Source summary pages (`wiki/sources/`)
```
## Key Points
## Notable Quotes
## Connections
## Notes (my synthesis / critique)
```

### Query pages (`wiki/queries/`)
```
## Question
## Answer
## Supporting pages
## Date
```

---

## Cross-Referencing Rules

- Every entity/concept page must link to the source summaries that informed it
- Source summaries must link to every entity and concept they reference
- If two pages discuss the same topic from different angles, they should link to each other
- When updating one page, check if related pages also need updates

---

## Session Start

At the start of each session:
1. Read this file (OPENCODE.md) to re-establish context
2. Read `wiki/log.md` to see recent activity
3. Read `wiki/index.md` to see the current state of the wiki
4. Ask if you want to ingest something, ask a question, or run lint
