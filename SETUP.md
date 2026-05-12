# Setup LLM Wiki — OpenCode + RunPod + Ollama

## Architettura

```
Locale (WSL)                     RunPod (cloud)
┌─────────────────┐              ┌──────────────────┐
│ ~/LLM/llm-wiki  │  richieste   │ RTX 4090         │
│   raw/sources/  │ ──────────►  │ Ollama           │
│   wiki/         │              │ Qwen 3 8B        │
│   AGENTS.md     │  risposte    │                  │
│                 │ ◄────────────│  proxy.runpod.net│
│   opencode      │              │                  │
└─────────────────┘              └──────────────────┘
```

## Componenti

### RunPod (GPU cloud)
- **Pod**: RTX 4090 (24GB VRAM)
- **Template**: RunPod PyTorch 2.8
- **LLM**: Ollama + Qwen 3 8B
- **Accesso**: HTTP Proxy su porta 11434

### WSL (locale)
- **Wiki**: `/home/dpac/LLM/llm-wiki/`
- **OpenCode**: configurato in `~/.config/opencode/config.json`
- **Provider**: Ollama via proxy RunPod

## Config di OpenCode

`~/.config/opencode/config.json`:

```json
{
  "$schema": "https://opencode.ai/config.json",
  "model": "ollama/qwen3:8b",
  "provider": {
    "ollama": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "Ollama (RunPod)",
      "options": {
        "baseURL": "https://<URL>.proxy.runpod.net/v1"
      },
      "models": {
        "qwen3:8b": {
          "name": "Qwen 3 8B"
        }
      }
    }
  },
  "keybinds": {
    "input_paste": "alt+v"
  }
}
```

## Struttura wiki

```
llm-wiki/
├── AGENTS.md          # Istruzioni per OpenCode
├── SETUP.md           # Questo file
├── raw/
│   └── sources/       # Documenti originali (PDF, note, articoli)
└── wiki/
    ├── index.md       # Indice
    ├── log.md         # Registro operazioni
    ├── entities/      # Pagine entità (persone, luoghi, organizzazioni)
    ├── concepts/      # Pagine concetti (idee, framework)
    ├── sources/       # Riepiloghi fonti
    └── queries/       # Domande file
```

## Workflow base

1. **Aggiungi documento**: metti un file in `raw/sources/`
2. **Ingestisci**: chiedi a OpenCode di leggerlo e aggiornare il wiki
3. **Interroga**: fai domande al wiki
4. **Lint**: chiedi health-check periodico

## Comandi utili pod RunPod

```bash
# Avviare Ollama su tutte le interfacce
pkill ollama
OLLAMA_HOST=0.0.0.0:11434 ollama serve &

# Scaricare un modello
ollama pull qwen3:8b

# Lista modelli
ollama list
```

## URL proxy RunPod

Il proxy HTTP si trova in: **Dashboard RunPod → Connect → HTTP Proxy → Port 11434**

Sostituire l'URL nel `config.json` se il proxy viene rigenerato.

---

## Storico setup (12 Maggio 2026)

### Prima sessione
- Creato pod RunPod RTX 4090 (template PyTorch 2.8)
- Installato Ollama, provato `llama3.1:8b` e `qwen2.5-coder:14b`
- Tool calling non funzionava bene → passato a `qwen3:8b`
- Rinominato `OPENCODE.md` → `AGENTS.md` (OpenCode carica AGENTS.md automaticamente)
- Configurato OpenCode in locale per usare Ollama su RunPod

### QMD installazione
- Installato `@tobilu/qmd` in locale (WSL) e sul pod RunPod
- Embedding locale: 8 minuti su CPU (73 chunks, 35 documenti)
- Embedding su GPU (RunPod): 17 secondi
- Query con reranking su GPU: ~20 secondi
- QMD su CPU locale era lentissimo per via del reranking
- Creato `qmd-search.sh` (rsync + query su GPU)

### QMD come MCP
- Tentata integrazione QMD come MCP server in OpenCode
- Non riuscita per problemi di PATH con npm Windows vs WSL
- Skill QMD installata in `~/.agents/skills/qmd/` e linkata a OpenCode

### Configurazione finale
| Cosa | Dove |
|---|---|
| Wiki (raw/, wiki/) | Locale WSL |
| OpenCode | Locale WSL |
| QMD ricerca | RunPod (GPU) |
| LLM (Qwen 3 8B) | RunPod (RTX 4090) |

### GitHub
- Repository: `github.com/dpacquola/llmwiki.git`
- Pushato dopo primo setup con commit: "Switch to OpenCode, add QMD search on RunPod, ingest new sources"

### Pulizia pod
- Rimossi `llama3.1:8b` e `qwen2.5-coder:14b` da Ollama (liberati ~14 GB)
- Mantenuti: `qwen3:8b` (5.2 GB), modelli QMD (2.2 GB)
