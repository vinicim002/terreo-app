<!--
Relatório de sincronização
- Versão: 1.2.1 → 2.0.0 (MAIOR: princípio VI redefinido — dois clientes, app nativo Expo e PWA Next.js)
- Princípios alterados:
  - IV. Para qualquer pessoa usar: app nas lojas (iOS e Android) e também pelo link (PWA), sem obrigar a instalar.
  - VI. Simples e na stack combinada: interface vira "Clientes" (app Expo/React Native + PWA Next.js) com pacote
    comum de regras, permissões, esquemas e textos; publicação pelo EAS; monorepo com mobile e pacote comum.
  - VII. Pronto é verificado: testes de ponta a ponta também no app nativo.
- Restrições: sessão no app em armazenamento seguro do aparelho; front-end primeiro vale para os dois clientes.
- Seções acrescentadas/removidas: nenhuma.
- Modelos em .specify/templates/: sem mudança necessária (genéricos).
- Pendências: CLAUDE.md e docs/documentacao/03-arquitetura.md citam só o PWA — atualizar na spec 007;
  ferramenta de e2e mobile, pacote comum, ordem de migração e VLibras no app ficam para a spec 007.
-->

# Constituição do Térreo

## Princípios

### I. Português em tudo que a pessoa lê

Especificações, planos, tarefas, documentação, textos da interface, mensagens de erro e comentários são em português do
Brasil, com acentuação correta. Identificadores de código (variáveis, funções, tabelas, colunas, rotas) ficam em
inglês. Textos da interface ficam separados do código, porque o app também será usado em inglês e espanhol. Datas
mostradas à pessoa seguem o fuso de Brasília.

**Por quê**: quem usa e quem mantém o app lê português; o código segue o padrão das bibliotecas.

### II. A documentação é a fonte oficial

`docs/` descreve como o produto é (documentação, backlog e histórico de alterações) e é publicada também em PDF;
`specs/NNN-nome/` descreve cada mudança. Mudança de comportamento atualiza `docs/` junto com o código. O `spec.md` diz **o quê e por quê**, sem tecnologia; a tecnologia fica no
`plan.md`. Decisões em aberto ficam marcadas como em aberto, não supostas. As regras de negócio do produto (o
"minimundo") são a referência de toda spec.

**Por quê**: o que não está escrito se perde quando outra pessoa entra no projeto.

### III. Segurança e dados pessoais primeiro (INEGOCIÁVEL)

- Guardar o mínimo: nada de CPF, data de nascimento ou número de documento de visitantes.
- Telefones, fotos, placas, entregas e códigos de entrega são dados pessoais (LGPD): acesso só com login e só para
  quem precisa. Códigos e entregas de um morador nunca vão para o grupo do WhatsApp nem para outros moradores.
- Avisos anônimos (como o de barulho) não guardam nem mostram quem enviou.
- Segredos (tokens, senhas, chaves de API, credenciais do WhatsApp) só em variáveis de ambiente (`.env`), nunca no
  código nem no repositório. Nenhum arquivo sensível ou dado real de moradores é versionado.
- Toda rota que altera dados exige login e confere o perfil (morador, portaria, síndico).

**Por quê**: o app guarda dados de famílias que moram no mesmo prédio; um vazamento afeta a segurança física delas.

### IV. Para qualquer pessoa usar

- A tela da portaria é a mais simples possível: botões grandes, ícones, pouco texto, e todo registro pode ser feito por
  voz.
- Acessibilidade é requisito: tamanho de letra, alto contraste, leitura em voz alta, legendas, modo escuro e Libras.
- Entrar sem senha (código pelo WhatsApp). O app está nas lojas (iOS e Android), mas instalar não é obrigatório: o
  mesmo uso existe pelo link (PWA), no celular ou no computador da portaria.

**Por quê**: o público inclui idosos e funcionários com pouca familiaridade com tecnologia.

### V. WhatsApp junto, não no lugar

Tudo o que é importante também chega pelo WhatsApp do condomínio: avisos gerais no grupo, avisos pessoais no privado.
Funções essenciais (como informar código de entrega) precisam funcionar também por mensagem no WhatsApp. Alertas de
emergência chegam sempre a todos, sem respeitar preferências de notificação.

**Por quê**: ninguém pode ficar de fora por não usar o app.

### VI. Simples e na stack combinada

Stack fixa (decidida em 2026-11-15; clientes revistos em 2026-12-20):

- **Clientes**: dois, com as mesmas funcionalidades e a mesma API.
  - **App nativo** para iOS e Android em Expo (React Native) + TypeScript (`system-terreo-app-mobile/`), com
    notificações, câmera e voz pelos recursos nativos do aparelho; publicado nas lojas pelo EAS.
  - **PWA** em Next.js (App Router) + TypeScript (`system-terreo-app-frontend/`), Tailwind CSS + shadcn/ui (ícones
    lucide), Web Push padrão (VAPID), reconhecimento de voz do navegador, VLibras. Continua para demonstração, acesso
    pelo link e a portaria no computador.
  - Regras de negócio do lado do cliente, permissões, esquemas de dados e textos (pt, en, es) ficam num **pacote
    comum** usado pelos dois clientes, nunca duplicados. Os clientes só montam telas: as regras de negócio ficam no
    back-end, chamado pela API.
- **Back-end**: Python + FastAPI + SQLAlchemy + Alembic + PostgreSQL; tarefas em segundo plano e agendadas com ARQ +
  Redis; fotos no Cloudflare R2 (bucket privado, acesso só por URL assinada de curta duração).
- **WhatsApp**: Evolution API em contêiner próprio, sempre atrás de um serviço de envio trocável e com fila (limite de
  ritmo para evitar bloqueio do número).
- **Infraestrutura**: monorepo (`system-terreo-app-mobile/`, `system-terreo-app-frontend/`,
  `system-terreo-app-backend/` e o pacote comum), Docker Compose no desenvolvimento e na VPS, Caddy como proxy reverso
  com HTTPS.
- **Multi-condomínio desde o início**: todo dado pertence a um condomínio e toda consulta filtra por ele.

Dependência nova, serviço novo ou camada nova só entra com justificativa no `plan.md` (seção de complexidade).
Mudança de banco sempre por migração Alembic nova; migração já aplicada não é editada. Funcionalidades da seção "Ideias
para o futuro" do minimundo não entram sem spec própria.

**Por quê**: um app simples e parecido por dentro com os outros projetos é mais fácil de manter e de ajustar durante o
piloto.

### VII. Pronto é verificado

Toda regra de negócio tem teste automatizado no back-end (pytest) cobrindo o caminho feliz, a recusa por permissão, o
isolamento entre condomínios e os casos-limite da spec. Nos clientes, testes unitários para o pacote comum, componentes e
serviços; Playwright para os fluxos principais do PWA em tela de celular; e uma ferramenta de ponta a ponta para
celular nativo (escolhida no plano da spec do app) para os fluxos principais do app em iOS e Android. Telas são validadas pelo `quickstart.md` da spec, com os cenários escritos
antes da implementação. Os comandos de teste e lint entram no `CLAUDE.md` quando o código existir.

**Por quê**: o teste e o roteiro de validação são a revisão quando não há outra pessoa revisando.

## Restrições do Térreo

- Três perfis com interfaces distintas: morador, portaria (porteiros e funcionários) e síndico.
- A unidade é o apartamento. O síndico cadastra o apartamento e o morador responsável; só o responsável convida ou
  remove as outras pessoas do apartamento. Enquetes oficiais têm um voto por apartamento.
- Piloto: Edifício Taquaretinga.
- Ordem de construção: front-end primeiro, nos dois clientes. As telas usam serviços tipados com dados locais; depois
  os mesmos serviços passam a chamar a API, sem mudar as telas.
- Escopo do piloto: todas as funcionalidades do minimundo, exceto "Ideias para o futuro".
- A sessão usa token aleatório; o banco guarda só o hash. No PWA, o token fica em cookie httpOnly (Secure em
  produção); no app, no armazenamento seguro do aparelho (Keychain no iOS, Keystore no Android). Expira após 6 meses
  sem uso e pode ser revogada.

## Fluxo de trabalho

- Spec Kit: `/speckit-specify` → (`/speckit-clarify`) → `/speckit-plan` → `/speckit-tasks` → (`/speckit-analyze`) →
  `/speckit-implement`. Cada mudança relevante tem sua pasta em `specs/NNN-nome/`, numerada em sequência.
- Correção pequena e óbvia (texto, bug de uma linha) não precisa de spec.
- Commits: `<prefixo em inglês>: <descrição em português>` (ex.: `feat: adiciona cadastro de entregas`). Autor é só a
  pessoa que fez o commit; **nunca** coautor de IA, `Co-Authored-By` de ferramenta ou "Generated with". Commitar só
  quando o desenvolvedor pedir.
- Antes de cada commit, conferir que nenhum arquivo sensível (`.env`, credenciais, dados reais) está incluído.

## Documentação e encerramento do dia

- A documentação completa do projeto existe também em PDF (`docs/pdf/terreo-documentacao.pdf`), gerado por
  `uv run scripts/gerar_pdf.py` a partir de `docs/documentacao/`, `docs/backlog.md` e `docs/changelog.md`. Ela serve
  para manutenção, para quem entra no projeto e para apresentar as funcionalidades a clientes.
- Ao fim de cada dia de trabalho (`/encerrar-dia`): o changelog recebe o que foi adicionado, alterado e removido; o
  backlog e os capítulos afetados são atualizados; o PDF é gerado de novo e commitado.
- O app terá um painel de desenvolvimento (fora da versão publicada) com andamento, backlog, histórico e documentos.

## Governança

Esta constituição vale acima de qualquer outro guia do projeto. Todo `plan.md` confere cada princípio na
"Verificação da constituição"; violação só entra justificada na seção de complexidade. Versão: MAIOR remove ou
redefine princípio; MENOR acrescenta princípio ou seção; CORREÇÃO só ajusta texto.

**Versão**: 2.0.0 | **Ratificada**: 2026-11-15 | **Última alteração**: 2026-12-20
