# FreeLLM no Render — guia do Rafael

Objetivo: FreeLLM rodando na nuvem com endereço HTTPS, para o RafaeelDev IA
(https://rafaeeldev-ia.vercel.app) conversar com ele sem depender do Termux.

## Passo a passo

1. Crie a conta gratuita no Render: https://render.com → **Get Started** →
   entrar com o **GitHub** (mesma conta dos seus repositórios). Não pede cartão
   no plano free.
2. Crie o repositório no GitHub (o Muse não tem permissão para criar
   repositório na sua conta): github.com → **New repository** → nome
   **freellmapi-render** → **Private** → Create. Depois **uploading an
   existing file** e arraste os 5 arquivos do ZIP `freellmapi-render.zip`
   (descompactado) → **Commit changes**.
3. No painel do Render: **New +** → **Blueprint** → conecte o repositório
   **freellmapi-render** (autorize o Render a enxergar esse repositório
   quando ele pedir).
4. O Render lê o `render.yaml` e mostra o serviço **rafaeeldev-freellm**
   no plano **Free**. Confira e clique em **Apply / Deploy Blueprint**.
   - Não precisa preencher variável nenhuma: a chave de criptografia é gerada
     pelo próprio Render.
5. Aguarde o primeiro deploy (alguns minutos). Quando ficar **Live**, o
   endereço aparece no topo, algo como `https://rafaeeldev-freellm.onrender.com`
   (se o nome estiver ocupado, o Render acrescenta um sufixo — use o endereço
   que ele mostrar).
6. Abra esse endereço no navegador: é o dashboard do FreeLLM. Crie sua conta
   (e-mail + senha forte, guarde no gerenciador de senhas).
   - Se ele pedir **Setup code**: no Render, abra o serviço → aba **Logs** →
     procure a linha `First-run setup code: ...` e cole o código no formulário.
7. No dashboard, página **Keys**: cole as chaves dos provedores gratuitos
   (Google, Groq, Cerebras etc.) — as mesmas que você usaria no Termux.
8. Ainda em **Keys**, copie a **chave unificada** nova (começa com
   `freellmapi-`). É uma chave nova, diferente da do Termux.
9. Abra https://rafaeeldev-ia.vercel.app → **Ajustes → FreeLLM**:
   - URL base: `https://SEU-SERVICO.onrender.com/v1`
     (troque SEU-SERVICO pelo endereço real do passo 5, mantendo o `/v1`)
   - Cole a chave unificada nova
   - **Testar e buscar modelos** → escolha um modelo → manda um "oi".

## Avisos honestos do plano gratuito

- **Dorme:** depois de ~15 minutos sem uso, o serviço dorme. A primeira
  mensagem depois disso demora ~1 minuto para acordar. É normal, não é erro.
- **Disco temporário:** no plano free não há disco persistente. Um redeploy
  ou um spin-down longo **pode resetar** a conta e as chaves cadastradas no
  dashboard. Se isso acontecer, é só recriar a conta e colar as chaves de novo.
  - Para não perder nada, depois dá para ligar o backup externo: no Render,
    serviço → **Environment**, adicionar `FREEAPI_DB_BACKUP_URL` (endereço
    HTTPS que aceita GET/PUT de um arquivo) e, se precisar,
    `FREEAPI_DB_BACKUP_TOKEN`. O backup é criptografado. Me chama que eu
    configuro uma rota gratuita com você.
- **Não troque** a variável `ENCRYPTION_SEED` no Render depois de cadastrar
  chaves: ela é a base da criptografia das chaves salvas.
- O dashboard fica público na internet, protegido pela sua conta/senha e a API
  pela chave unificada. Use senha forte e não compartilhe a chave unificada.
- O FreeLLM do Termux continua funcionando como reserva; são instalações
  separadas, com chaves unificadas diferentes.

## Se algo der errado

- Deploy falhou: abra **Logs** no Render e me manda print do erro.
- Dashboard não abre: espere 1 minuto (pode estar acordando) e recarregue.
- RafaeelDev IA não conecta: confira se a URL termina em `/v1`, se a chave é a
  nova do Render (não a do Termux) e se o serviço está **Live**.
