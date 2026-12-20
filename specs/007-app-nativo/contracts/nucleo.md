# Contrato: pacote comum `@terreo/core` (`system-terreo-app-core/`)

TypeScript puro, sem React, DOM, Next.js ou módulos nativos. Usado pelo PWA e pelo app. Tudo o que é regra de negócio,
permissão, validação, texto ou cor fica aqui (RF-003, CS-008).

## Exportações

| Caminho | Conteúdo | Origem no PWA |
|---|---|---|
| `@terreo/core/services` | `createServices(repo, options)`, `Services`, `ServiceContext`, `Actor`, `ServiceError`, todos os serviços das specs 001–005, `notify`, `runDue`, `parseDeliveryMessage` | `src/services/*` (menos `local/db.ts`) |
| `@terreo/core/schemas` | esquemas Zod e tipos | `src/services/schemas.ts` |
| `@terreo/core/permissions` | matriz de permissões | `src/services/permissions.ts` |
| `@terreo/core/repository` | interface `Repository`, `INDEXES`, `StoreName`, `createMemoryRepository`, `seedRows`, `SEED_VERSION` | `base.ts`, `memory/`, `local/seed*.ts` |
| `@terreo/core/i18n` | `messages` (pt, en, es, ICU), `Locale`, `detectLocale(tags)`, formatação de data e hora em Brasília | `messages/*.json`, `src/i18n/datetime.ts` |
| `@terreo/core/phone` | celular por país (`libphonenumber-js`) | `src/phone/phone.ts` |
| `@terreo/core/screens` | catálogo de telas com **nome** do ícone (texto), grupos, barra de baixo, "Mais" | `src/navigation/screens.ts` |
| `@terreo/core/theme` | tokens das quatro aparências (identidade Portal) como objeto TS; gerador do `tokens.css` do PWA | `src/theme/tokens.css` |
| `@terreo/core/platform` | interfaces que cada cliente implementa: `uuid()`, `sha256Hex()`, `now()`, `AppMode` | `src/lib/crypto.ts`, `src/config/app-mode.ts` |

## Regras

- O núcleo não lê `process.env`: o modo (`dev` | `demo` | `real`) e as funções de plataforma entram por
  `createServices(repo, { mode, now, uuid, otpCode })`.
- Ícones: o catálogo guarda o nome (`"package"`, `"siren"`…); cada cliente mapeia para o seu componente
  (`lucide-react` no PWA, `lucide-react-native` no app). Um teste confere que todo nome existe nos dois mapas.
- Textos: as mesmas chaves e mensagens ICU nos dois clientes; o teste de chaves iguais e parâmetros ICU passa a rodar
  no núcleo.
- Cores: o `tokens.css` do PWA é gerado de `@terreo/core/theme` (script de build); o teste de contraste roda sobre o
  objeto TS e cobre as quatro aparências.
- Testes das regras (Vitest, ambiente Node) moram no núcleo; os clientes testam só telas e integração.
