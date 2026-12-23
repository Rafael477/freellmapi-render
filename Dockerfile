# Imagem oficial do FreeLLMAPI + ajuste mínimo para o Render:
# o Render gera segredos em base64, mas o FreeLLMAPI exige ENCRYPTION_KEY
# com exatamente 64 caracteres hexadecimais. O entrypoint deriva a chave
# (SHA-256) da semente gerada pelo Render — estável entre deploys.
FROM ghcr.io/tashfeenahmed/freellmapi:latest

COPY entrypoint.sh /entrypoint-render.sh
USER root
RUN chmod +x /entrypoint-render.sh && mkdir -p /app/server/data && chown -R node:node /app/server/data
USER node

ENTRYPOINT ["/entrypoint-render.sh"]
CMD ["node", "server/dist/index.js"]
