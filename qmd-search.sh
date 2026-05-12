#!/bin/bash
# QMD search on RunPod GPU
# Usage: ./qmd-search.sh "la tua domanda"

PORT=36037
HOST=213.181.111.2

rsync -aqz -e "ssh -p $PORT" /home/dpac/LLM/llm-wiki/ root@$HOST:/root/llm-wiki/ 2>/dev/null

ssh -p $PORT root@$HOST \
  "export NVM_DIR=\"\$HOME/.nvm\" && [ -s \"\$NVM_DIR/nvm.sh\" ] && \. \"\$NVM_DIR/nvm.sh\" \
  && cd /root/llm-wiki && qmd query \"$*\" -n 5"
