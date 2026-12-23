# freellmapi-render

FreeLLMAPI (imagem oficial `ghcr.io/tashfeenahmed/freellmapi:latest`) no
Render, plano gratuito, via Blueprint (`render.yaml`).

- `Dockerfile` — imagem oficial + entrypoint que deriva a `ENCRYPTION_KEY`
  (64 hex) da semente gerada pelo Render.
- `render.yaml` — Web Service free, health check `/api/ping`, CORS liberado
  para https://rafaeeldev-ia.vercel.app.
- `GUIA-RENDER.md` — passo a passo em PT-BR.

Nenhum segredo neste repositório.
