# Modelo de dados: App nativo

As entidades de negócio são as das specs 001 a 005, **sem mudança** (`id` UUID, `condominiumId`, datas ISO em UTC,
esquemas Zod), agora definidas uma vez no pacote comum `system-terreo-app-core/`. Dados de exemplo continuam na
versão 5 (`SEED_VERSION` 5): o app e o PWA de demonstração mostram o mesmo prédio.

Esta spec acrescenta só o que é **do aparelho** (não vai para a API) e o mapeamento das lojas no armazenamento do app.

## DeviceSession (sessão no aparelho) — mesmo formato nos dois clientes

| Campo | Tipo | Regras |
|---|---|---|
| deviceId | uuid | criado na primeira abertura; identifica o aparelho |
| sessionToken | texto | só no app: guardado no armazenamento seguro do sistema (Keychain/Keystore); some ao sair ou desinstalar |
| personId, activeRoleId | uuid | papel em uso (troca de papel) |
| lastUsedAt | data e hora | sessão expira com 6 meses sem uso (regra da spec 002) |

No PWA continua como hoje (IndexedDB + `localStorage` do aparelho); na Etapa 3 o token vira cookie httpOnly.

## DevicePreferences (preferências do aparelho) — ampliada

Campos atuais (`locale`, `theme`, `contrast`, `fontScale`, preferências de leitura) **mais**:

| Campo | Tipo | Regras |
|---|---|---|
| unlockOnOpen | booleano | padrão `false`; só no app; indisponível se o aparelho não tem bloqueio (RF-020) |
| notificationsAsked | booleano | já mostrou a explicação antes de pedir permissão (RF-009) |
| cameraAsked, speechAsked | booleano | idem para câmera e ditado |

## LocalNotificationRecord (notificação já mostrada) — só no app

| Campo | Tipo | Regras |
|---|---|---|
| notificationId | uuid | o `Notification` da spec 003 que originou a notificação do celular |
| shownAt | data e hora | evita mostrar duas vezes a mesma; limpa com 30 dias |

**Fluxo**: o `notify` (núcleo) grava `Notification` como hoje → a ponte de notificações do app vê as novas da pessoa
conectada, ainda não mostradas → mostra a notificação do celular com o canal certo (`emergency`/`general-alert` no canal
de alerta, com som; demais no canal padrão, respeitando "Como receber") → grava o registro. Tocar abre a rota do
assunto (`contracts/notificacoes.md`).

## AppVersionPolicy (versão do app) — local nesta etapa

| Campo | Tipo | Regras |
|---|---|---|
| minimumSupported | texto (semver) | nesta etapa vem da configuração do build; na Etapa 3, da API |
| current | texto | versão instalada |

Abaixo do mínimo → tela "Atualize o Térreo" com o link da loja/teste (RF-015).

## Armazenamento do app (lojas em SQLite)

Uma tabela por loja do `Repository` (as mesmas de `INDEXES` em `base.ts`): `id TEXT PRIMARY KEY`, `data TEXT`
(o JSON validado pelo esquema Zod) e uma coluna por índice declarado em `INDEXES` (com índice SQL). A tabela `meta`
guarda `SEED_VERSION` e a versão do esquema local. Mesma semântica do IndexedDB: `byIndex`, `get`, `all`, `put`,
`remove`, `resetSeed` numa transação.
