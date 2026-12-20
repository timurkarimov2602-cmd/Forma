# Forma — remote Ollama model

This folder contains a starter Modelfile and download script for the community GGUF linked by the project owner.

## Important
- The repository name says "Claude-Sonnet-5.5", but this is a third-party community GGUF. It is **not an official Anthropic Claude model**. Its actual base model, quality, and license should be independently verified.
- A GGUF file of roughly 5 GB needs more than 5 GB of RAM to run. Allow extra memory for context and runtime; a server with 12 GB+ RAM is a safer starting point, but actual requirements depend on the GGUF quantization and architecture.
- Ollama must support the GGUF architecture. If `ollama create` fails, the file may use an unsupported architecture or metadata format.
- GitHub Pages only hosts the frontend. It cannot run Ollama or host model weights. A free, always-on server with enough RAM is not guaranteed.

## Create the model on a Linux server

1. Install Ollama using the official instructions: https://ollama.com/download
2. Copy this `server/` folder to the server (or clone the repository).
3. Run:

```bash
cd server
chmod +x setup-model.sh
./setup-model.sh
ollama run forma-sonnet
```

The script downloads the GGUF as `server/model.gguf` and creates the Ollama model tag `forma-sonnet`. Do not commit the downloaded GGUF to GitHub.

## Connect the Forma website

1. Put the Ollama API behind an HTTPS reverse proxy or authenticated gateway.
2. Do **not** expose port 11434 directly to the public internet: Ollama's API does not provide built-in user authentication.
3. Configure the gateway to allow requests from your GitHub Pages origin and to protect access with authentication/rate limits. Browser requests also need appropriate CORS headers.
4. Open Forma, choose **Настроить Ollama** in the sidebar, and enter the HTTPS API base URL (for example `https://ai.example.com`, without `/api`).
5. Forma will read `/api/tags`; select `forma-sonnet` in the model dropdown and send a test message.

Never put a private API token in `index.html`, JavaScript, or any public GitHub file. If your gateway requires a secret token, add a small authenticated backend; a static GitHub Pages site cannot safely keep that secret.
