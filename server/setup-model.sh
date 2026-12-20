#!/usr/bin/env bash
set -euo pipefail

# Download the community GGUF build. Verify the model source and license before use.
MODEL_URL="https://huggingface.co/diablomike20/Claude-Sonnet-5.5/resolve/main/model.gguf?download=true"
mkdir -p "$(dirname "$0")"
cd "$(dirname "$0")"

if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama is not installed. Install Ollama on this Linux server first: https://ollama.com/download"
  exit 1
fi

if [ ! -s model.gguf ]; then
  echo "Downloading model.gguf (about 5 GB)..."
  curl -L --fail --retry 3 "$MODEL_URL" -o model.gguf
fi

echo "Creating Ollama model forma-sonnet from GGUF..."
ollama create forma-sonnet -f Modelfile
echo "Done. Test with: ollama run forma-sonnet"
