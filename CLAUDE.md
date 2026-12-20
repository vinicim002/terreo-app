# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Converse com o usuário em português. A constituição em `.specify/memory/constitution.md` vale acima deste arquivo —
leia antes de especificar, planejar ou implementar.

## Regras de commit (obrigatórias)

- Formato: `<prefixo em inglês>: <descrição em português>` — ex.: `feat: adiciona cadastro de entregas`,
  `docs: atualiza README`, `chore: configura Spec Kit`.
- **Nunca** adicionar `Co-Authored-By` de IA (Claude, Cursor, Codex etc.), "Generated with" ou qualquer menção a
  ferramenta de IA em commits ou PRs. O autor é só a pessoa do projeto que fez o commit (git config dela).
- Commitar só quando o usuário pedir.
- Nunca versionar `.env`, senhas, chaves, credenciais ou dados reais de moradores. Conferir `git status` antes do
  commit. A pasta `arquivos-gerais-terreo/` está no `.gitignore` e não sobe.

## Documentação e PDF (obrigatório)

- `docs/documentacao/NN-*.md` (capítulos), `docs/backlog.md` e `docs/changelog.md` são a documentação oficial; o PDF
  `docs/pdf/terreo-documentacao.pdf` é gerado deles com `uv run scripts/gerar_pdf.py` (também anexa o `git log`).
- Quando o usuário for encerrar o dia (ou pedir para atualizar o PDF), use a skill `/encerrar-dia`: changelog
  (Adicionado/Alterado/Removido), backlog, capítulos afetados, PDF, conferência de segurança e commit se autorizado.
- Mudança de funcionalidade, stack ou estrutura de pastas atualiza o capítulo correspondente.
- O painel `/dev` (só no `next dev`) lê docs/, specs/, backlog e `git log` direto do repositório.

## Comandos

`make` pode não estar instalado (`sudo apt install make`); os equivalentes diretos estão em
`docs/documentacao/04-desenvolvimento.md`.

- Ambiente: `cp .env.example .env`, `cd system-terreo-app-frontend && npm ci`, `make dev` (= `docker compose up --build -d --renew-anon-volumes`).
  Interface http://localhost:3100, painel `/dev`, API `/api/health`.
- Testes: `make test` (Vitest + pytest), `make lint` (ESLint, Prettier, tsc, Ruff), `make e2e` (Playwright no contêiner
  `mcr.microsoft.com/playwright`, contra o `make dev`), `make e2e-build` (testes `@build`: PWA, sem internet,
  atualização, demonstração), `make perf` (Lighthouse).
- Um teste só: `cd system-terreo-app-frontend && npx vitest run tests/unit/<arquivo>`;
  `docker compose --profile e2e run --rm e2e npx playwright test tests/e2e/<arquivo> --project=pixel-7`;
  `cd system-terreo-app-backend && uv run pytest tests/<arquivo>::<teste>`.
- Build: `cd system-terreo-app-frontend && npm run build:demo` (exportação estática em `system-terreo-app-frontend/out/` + service worker).
- Depois de criar rotas novas, rode `cd system-terreo-app-frontend && npx next typegen` para atualizar os tipos `PageProps`/`LayoutProps`.
- Os testes e2e rodam com o navegador em `pt-BR`; o app detecta o idioma do aparelho.
- E2e entram com `signInAs(page, "responsible" | "family" | "pending" | "front-desk" | "manager")` de
  `system-terreo-app-frontend/tests/e2e/helpers.ts` (usa `window.__terreoDev`, só em dev/demo). Espere a página carregar dados antes de digitar
  (ex.: `toBeEditable()` ou um contador visível): o que é digitado antes da hidratação se perde.
- Build da versão real: `cd system-terreo-app-frontend && npm run build:real` (`out-real/`) + `make e2e-build-real` (testes `@build-real`).
- Testes unitários dos serviços: `tests/unit/auth-helpers.ts` (`setup()` com relógio controlado, `signIn()`).

## Publicação

Demonstração no Cloudflare Workers com arquivos estáticos (`terreo.v2n.tech`, raiz `system-terreo-app-frontend`, `npm run build:demo` +
`npx wrangler deploy`, `system-terreo-app-frontend/wrangler.jsonc`; `system-terreo-app-frontend/worker/index.js` repassa `/api/*` para `API_ORIGIN`) e API numa VPS compartilhada, em `~/terreo`
(projeto Compose `terreo-prod`, `infra/compose.prod.yaml`, sem portas publicadas, Cloudflare Tunnel próprio
`terreo-api.v2n.tech`). Nunca mexer em nada fora de `~/terreo` na VPS. Passo a passo: `docs/documentacao/05-publicacao.md`.

## Next.js 16 (leia `system-terreo-app-frontend/AGENTS.md`)

Esta versão difere do que você conhece: consulte `system-terreo-app-frontend/node_modules/next/dist/docs/` antes de usar APIs do Next.
Já verificado: `output: 'export'` não aceita rewrites nem route handlers dinâmicos (nem no `next dev`), por isso só é
ligado no build; `allowedDevOrigins` precisa incluir `web` (contêiner dos testes); `cacheComponents` fica desligado.
Arquivos `*.dev.tsx` não podem usar os tipos gerados `PageProps`/`LayoutProps` (não existem no build).

## Documentação das bibliotecas (Context7)

O MCP `context7` (em `.mcp.json`) traz a documentação atual das bibliotecas: consulte-o antes de usar ou atualizar
API de qualquer biblioteca ou framework (FastAPI, SQLAlchemy, Alembic, ARQ, next-intl, Serwist, Tailwind, shadcn/ui,
Playwright, Vitest etc.), pedindo a versão que está no `package-lock.json` / `uv.lock`. Para o Next.js, a fonte
primeira continua sendo `system-terreo-app-frontend/node_modules/next/dist/docs/` (é a versão instalada).

## Estado atual e stack

Stack na constituição (princípio VI) e em `docs/documentacao/03-arquitetura.md`: monorepo `system-terreo-app-frontend/` (Next.js App Router +
TS, Tailwind + shadcn/ui, next-intl pt/en/es, Vitest + Playwright) e `system-terreo-app-backend/` (FastAPI, SQLAlchemy, Alembic,
PostgreSQL, pytest, ARQ + Redis), fotos no Cloudflare R2, WhatsApp pela Evolution API atrás de serviço trocável com
fila, Web Push (VAPID), Docker Compose + Caddy em VPS.

Identidade visual **"Portal"** (desde 2026-12-20; kit em `arquivos-gerais-terreo/terreo-portal/`, local, com
`LEIA-ME.md`, `previa.html` e `public/marca/cores.css`): símbolo do T em forma de portal, **sem mascote**; laranja
`#E8590C`, petróleo `#102F35` (texto, fundo escuro, `theme-color`), menta `#B7DAD3`, marfim `#F7F5EF` (fundo claro),
branco e laranja escuro `#B83D05` (botões com texto branco 5,66 e links sobre marfim 5,2 — AA); Plus Jakarta Sans.
O laranja `#E8590C` é só para símbolo, ícones e áreas grandes (branco sobre ele dá 3,58, não serve para texto).
A troca no PWA (tokens, ícones, manifesto) é feita na spec 007; até lá `system-terreo-app-frontend/src/theme/tokens.css`
ainda tem a paleta antiga (sabiá, marrom, creme, `--primary` `#C2410C`). Cores só pelos tokens (o teste de contraste
confere a marca e AA/AAA).

Referências de design (regra do usuário): antes de criar ou redesenhar uma tela ou componente, pesquise na web
layouts de referência e use os melhores como base. Comece pelos sites de telas de **aplicativos de celular** (Mobbin,
Page Flows, Screenlane, Pttrns, Refero, UI Sources) e complemente com Dribbble, Behance e Pinterest. Diga quais
referências usou e o que aproveitou de cada uma. A referência inspira padrão e organização, não é copiada: a tela
final segue os tokens e a marca do Térreo, os mockups do projeto e a acessibilidade (AA, alvos de toque ≥ 48 px).

Regras de arquitetura que atravessam o código:
- Serviços sempre com `ServiceContext.actor`; permissões só em `system-terreo-app-frontend/src/services/permissions.ts` (matriz da spec 002).
- `crypto.randomUUID`/`crypto.subtle` não existem fora de HTTPS: use `system-terreo-app-frontend/src/lib/crypto.ts`.
- Next.js só renderiza telas; regra de negócio fica no FastAPI, chamado pelo navegador em `/api` no mesmo domínio.
- Front-end primeiro: telas consomem serviços tipados com dados locais, trocados depois pela API sem mudar as telas.
- Multi-condomínio: todo dado tem condomínio e toda consulta filtra por ele (testar o isolamento).
- Envios (WhatsApp, push) sempre pela fila ARQ, nunca direto da rota.

Onde a regra de negócio está **hoje** (antes da Etapa 3): a API FastAPI só tem `/api/health`; tudo roda no navegador.
Telas → hooks (`system-terreo-app-frontend/src/hooks/data.ts`, `system-terreo-app-frontend/src/auth/session.ts`) → `getServices()` (`system-terreo-app-frontend/src/services/index.ts`) →
`createServices` (`services/core.ts`, contrato em `services/contracts.ts`) sobre um `Repository` (`services/base.ts`):
IndexedDB em `services/local/` ou memória em `services/memory/` quando o IndexedDB falha. Dados de exemplo em
`services/local/seed*.ts`, recriados quando `SEED_VERSION` muda — suba-o ao mudar lojas ou dados de exemplo.
WhatsApp, push e o relógio de tarefas (`runDue`) são simulados nesse mesmo serviço e acionáveis pelo `/dev`.

Nome do app: **Térreo**. Os mockups usam "Condô" e "Edifício Aurora" — ignore esses nomes; o prédio piloto é o
**Edifício Taquaretinga**.

## Spec Kit

Spec **pausada**: `specs/006-participacao/` (decisão de 2026-12-20: replanejar depois do app nativo da spec 007, que vem antes — constituição 2.0.0; plano, tarefas e análise prontos para o PWA, implementação não iniciada: votos, apoios e indicações em lojas próprias,
aprovar sugestão cria melhoria, barulho sem autor no registro, `Listing` para prestadores e comércio, pesquisa por
trimestre, `SEED_VERSION` 6). Anterior: `specs/005-seguranca/` (implementada: `EmergencyAlert` e `GeneralAlert`, `EmergencyWatcher`
consulta a cada 3 s e abre a tela cheia, alerta geral no grupo e no privado de todos, repetição em 2 min no `runDue`,
"SOS" no `whatsappInbox`, `SEED_VERSION` 5). Anterior: `specs/004-portaria/` (implementada: `Delivery` única com estados, `runDue` com lembrete de
3 dias, `notify` com categoria só no app, código por WhatsApp reconhecido por `parseDeliveryMessage` e simulado no
`/dev`, ditar pelo reconhecimento de fala do aparelho, `SEED_VERSION` 4). Anterior: `specs/003-comunicacao/` (implementada: `runDue` idempotente para tarefas com horário, `notify`
único para canais — gerais só no grupo, privado só pessoal —, leituras de aviso por versão, voto oficial do responsável
com sugestões, `SEED_VERSION` 3 relativo a `now`). Anterior: `specs/002-acesso-e-cadastro/` (implementada: pessoa separada dos papéis, `ServiceContext.actor` com
matriz de permissões em `contracts/permissoes.md` conferida nos serviços, código e sessão simulados no aparelho,
`libphonenumber-js`, `SEED_VERSION` 2). Anterior: `specs/001-base-do-app/` (implementada) (plano em `plan.md`; decisões em `research.md`: Next.js com exportação
estática, next-intl sem idioma na URL, preferências aplicadas antes da pintura via atributos `data-*`, Serwist sobre
`system-terreo-app-frontend/out/`, serviços tipados sobre IndexedDB, painel `/dev` só em `next dev` via `pageExtensions` `.dev.tsx`,
`NEXT_PUBLIC_APP_MODE` = dev|demo|real, demonstração no Cloudflare Pages, portas web 3100 / api 8100 / db 5440 /
redis 6390).

Fluxo: `/speckit-specify` → `/speckit-clarify` (**sempre**, regra do usuário) → `/speckit-plan` → `/speckit-tasks` → `/speckit-analyze` (**sempre**, regra do usuário) →
`/speckit-implement`. Cada mudança relevante vira `specs/NNN-nome/` (numeração sequencial). `spec.md` = o quê e por quê,
sem tecnologia; `plan.md` = como, com "Verificação da constituição". Scripts e modelos ficam em `.specify/`; as skills
em `.claude/skills/speckit-*`.

## Material de referência (só local, não versionado)

- `arquivos-gerais-terreo/minimundo-terreo.md` — **fonte das regras de negócio**. Use como entrada do
  `/speckit-specify`.
- `arquivos-gerais-terreo/terreo_telas/` — mockups: `pranchas_{1_morador,2_portaria,3_sindico}.png` e telas
  individuais `telas/NN_nome.png` (01–29 morador, 30–35 portaria, 36–42 síndico).
- `arquivos-gerais-terreo/terreo-portal/` — identidade "Portal" atual (logos, símbolo, ícones de app, manifesto,
  cores). O kit antigo do sabiá foi apagado.
- Arquivos `*:Zone.Identifier` são lixo do WSL; ignore.

## Conceitos de domínio que atravessam o sistema

- **Três perfis** com interfaces distintas: morador, portaria e síndico. A UI da portaria é mínima (botões grandes,
  ícones, registro por voz).
- **Unidade = apartamento.** Síndico cadastra apartamento + responsável; só o responsável convida/remove moradores.
  Enquetes oficiais: um voto por apartamento.
- **Login sem senha**: celular → código pelo WhatsApp; sessão persistente, novo código ao trocar de aparelho ou após
  ~6 meses sem uso.
- **WhatsApp é canal de primeira classe**: avisos gerais no grupo, pessoais no privado; moradores confirmam leitura e
  cadastram códigos de entrega por mensagem. A camada de notificação despacha para push + WhatsApp conforme o tipo e as
  preferências do morador — exceto emergências, que chegam a todos.
- **Privacidade**: sem CPF/nascimento/documento de visitante; entregas e códigos nunca no grupo; aviso de barulho
  anônimo.
- **Fluxos encadeados**: sugestão aprovada vira melhoria e notifica quem deu "gostei"; mudança aprovada reserva o
  elevador e avisa vizinhos; aviso agendável e marcável como resolvido.
- **Plantão automático** pela escala (porteiros 6–14h, 14–22h, 22–6h, folgas em rodízio — regras ainda em aberto).
- "Ideias para o futuro" do minimundo estão fora do escopo inicial.
