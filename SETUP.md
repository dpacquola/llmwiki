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
