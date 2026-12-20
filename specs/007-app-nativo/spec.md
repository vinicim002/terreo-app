# Especificação: App nativo para iOS e Android

**Branch**: `main` (sem branch própria da funcionalidade)

**Criada em**: 2026-12-20

**Status**: Rascunho

**Entrada**: decisão de 2026-12-20 (constituição 2.0.0): o Térreo passa a ser também um aplicativo instalado pelas
lojas (App Store e Google Play), com sensação de app nativo, para os três perfis (morador, portaria, síndico),
mantendo o PWA para quem não instala (demonstração, link, portaria no computador). O app oferece as funcionalidades
das specs 001–005 com as mesmas regras e textos, sem duplicar regras entre os dois clientes; recebe notificações com o
app fechado (emergência para todos); usa câmera e ditado do aparelho; funciona com internet ruim ou sem internet;
respeita acessibilidade, privacidade, a identidade visual e os mockups; tem modo de demonstração. Fora do escopo: spec
006 (pausada) e "Ideias para o futuro". Em aberto: VLibras no app e ordem de entrega das telas.

## Esclarecimentos

### Sessão 2026-12-20

- P: O app desta spec usa dados locais e notificações simuladas (Etapa 2) ou já a API e as notificações reais (Etapa
  3)? → R: Dados locais, como o PWA (front-end primeiro). As notificações do celular ficam prontas no app (permissão,
  som da emergência, abrir a tela do assunto) e são disparadas no próprio aparelho a partir dos dados locais e do
  painel de desenvolvimento; a entrega pelo servidor a outros aparelhos entra na Etapa 3, junto com o PWA.
- P: Até onde vai a distribuição nesta spec? → R: Só teste interno (teste da Apple e teste fechado do Google Play);
  lojas públicas ficam para o piloto (Etapa 4).
- P: Libras no app nesta spec? → R: Fica para depois; nesta spec o app atende leitores de tela e letra do sistema.
- P: A spec entrega todas as telas das specs 001–005 ou só a base e o morador? → R: Tudo das 001–005 nos três
  perfis, numa spec só, entregue por fases na ordem das histórias.
- P: O app pede Face ID, digital ou a senha do celular para abrir? → R: Opcional: preferência "Pedir Face ID/digital
  ao abrir", desligada por padrão; a emergência nunca espera o desbloqueio.
- P: Tablet e horizontal? → R: Feito para celular na vertical; em tablet funciona com largura limitada, sem telas
  próprias para tablet nem para a horizontal.
- P: Qual identidade visual o app segue? → R: A nova identidade "Portal" (`arquivos-gerais-terreo/terreo-portal/`):
  símbolo do T em forma de portal, sem mascote; cores laranja `#E8590C`, petróleo `#102F35`, menta `#B7DAD3`, marfim
  `#F7F5EF`, branco e laranja escuro `#B83D05` (botões com texto branco e links); Plus Jakarta Sans. O PWA passa para a
  mesma identidade nesta spec, para os dois clientes ficarem iguais. Os mockups valem para a organização das telas, não
  para as cores nem o mascote.

**Referências**: `.specify/memory/constitution.md` (2.0.0, princípios IV, VI e VII, restrição de sessão),
`specs/001-base-do-app/` a `specs/005-seguranca/` (funcionalidades e regras que o app repete),
`arquivos-gerais-terreo/terreo_telas/` (mockups 01–42, só organização das telas),
`arquivos-gerais-terreo/terreo-portal/` (identidade visual "Portal", que substitui o kit do sabiá),
`docs/backlog.md` (Etapas 2 e 3).

## Cenários de uso e testes *(obrigatório)*

### História 1: Instalar o app e entrar (Prioridade: P1)

Um morador do 804 recebe o convite do síndico, procura "Térreo" na loja do celular, instala e abre. Digita o celular,
recebe o código pelo WhatsApp do condomínio, entra e vê as boas-vindas e as regras, como no PWA. Fecha o app e, dias
depois, abre de novo já dentro, sem pedir código. Quem tem mais de um papel (morador e síndico, por exemplo) troca de
papel pelo app.

**Por que esta prioridade**: sem entrar, nenhuma outra tela do app tem valor; é a base de todo o resto.

**Teste independente**: instalar o app num celular de teste, entrar com o celular do responsável do 804 pelo código,
fechar o app, abrir de novo e continuar dentro; trocar para o papel de síndico com uma pessoa que tenha os dois.

**Cenários de aceite**:

1. **Dado** o app recém-instalado, **quando** a pessoa informa um celular cadastrado e o código recebido, **então**
   entra com as mesmas regras do PWA (spec 002): código de uso único, tentativas limitadas, primeiro acesso com
   boas-vindas e aceite das regras.
2. **Dado** uma pessoa conectada, **quando** fecha e reabre o app (inclusive depois de reiniciar o celular), **então**
   continua conectada, até 6 meses sem uso ou até a sessão ser revogada.
3. **Dado** a sessão guardada, **então** ela fica no armazenamento protegido do aparelho, inacessível a outros apps, e
   some quando o app é desinstalado ou a pessoa sai.
4. **Dado** uma pessoa com mais de um papel, **quando** troca de papel, **então** vê a interface daquele perfil
   (morador, portaria ou síndico), como no PWA.
5. **Dado** um celular não cadastrado, **então** o app mostra a mesma mensagem do PWA e não envia código.

---

### História 2: O morador usa o dia a dia pelo app (Prioridade: P2)

O morador vê o início com o que importa hoje, lê avisos e confirma a leitura, vota nas enquetes, consulta agenda e
reuniões, informa códigos de entrega (digitando ou ditando), avisa visitantes, gerencia o apartamento (responsável),
vê contatos importantes e muda as preferências de idioma, tema, alto contraste e tamanho de letra. Tudo com a mesma
regra e os mesmos textos do PWA, mas com navegação e gestos de aplicativo do celular.

**Por que esta prioridade**: o morador é o maior público e o motivo de ter app nas lojas.

**Teste independente**: com o responsável do 804, percorrer início, avisos (confirmar leitura), enquete (votar),
agenda, novo código de entrega por voz, aviso de visitante e preferências; conferir que o resultado aparece igual no
PWA com a mesma pessoa.

**Cenários de aceite**:

1. **Dado** o morador no app, **então** encontra as mesmas funcionalidades de morador das specs 001–005, com os mesmos
   textos em pt, en e es.
2. **Dado** uma ação feita no app (votar, confirmar leitura, cadastrar código), **então** o resultado e as
   permissões são os mesmos que no PWA (ex.: um voto oficial por apartamento, só o responsável convida moradores).
3. **Dado** o morador no app, **então** a navegação segue o padrão de aplicativo de celular: barra de baixo, voltar
   pelo gesto ou botão do sistema, telas que deslizam, puxar para atualizar.
4. **Dado** o morador cadastrando um código de entrega ou um recado, **quando** toca no microfone, **então** dita pelo
   reconhecimento de fala do aparelho, como no PWA.

---

### História 3: Notificações com o app fechado, emergência para todos (Prioridade: P3)

A moradora do 804 está com o app fechado e o celular no bolso. Chega uma encomenda: ela recebe a notificação do
celular e, ao tocar, abre direto a entrega. Quando um morador pede ajuda, o porteiro de plantão recebe a emergência
mesmo com o app fechado, com som e vibração, e ao tocar cai na tela cheia do alerta. Um alerta geral chega a todos os
moradores, ignorando as preferências.

**Por que esta prioridade**: notificação fora do app é o maior ganho de ser nativo, e a emergência depende dela.

**Teste independente**: com o app em segundo plano no celular do porteiro de plantão, disparar pelo painel de
desenvolvimento uma emergência do 804 nos dados locais; a notificação aparece com som, e o toque abre a tela cheia do
alerta. Repetir com uma encomenda para o 804 e um alerta geral. (Nesta etapa a notificação nasce no próprio aparelho;
a entrega pelo servidor a outros celulares é da Etapa 3.)

**Cenários de aceite**:

1. **Dado** o app fechado ou em segundo plano, **quando** acontece algo que gera notificação para a pessoa (regras de
   `notify` da spec 003), **então** ela recebe a notificação do celular respeitando as preferências de "Como receber".
2. **Dado** uma emergência ou um alerta geral, **então** a notificação chega a todos os destinatários definidos na spec
   005, ignorando preferências, com som e vibração de alerta.
3. **Dado** uma notificação recebida, **quando** a pessoa toca nela, **então** o app abre na tela daquele assunto (a
   entrega, o aviso, a tela cheia da emergência).
4. **Dado** o primeiro uso, **então** o app explica por que precisa de notificações antes de pedir a permissão do
   sistema; se a pessoa negar, o app avisa que emergências não chegarão com o app fechado e mostra como ativar.
5. **Dado** uma notificação sobre entrega ou código, **então** o texto que aparece na tela bloqueada não mostra o código
   de entrega.

---

### História 4: Portaria e síndico pelo app (Prioridade: P4)

O porteiro usa o app no celular da portaria com a interface mínima (botões grandes, ícones, voz): registra encomenda
tirando a foto pela câmera do aparelho, consulta códigos por apartamento, confirma visitantes, vê a equipe de plantão e
recebe emergências em tela cheia. O síndico publica avisos, marca reuniões, faz enquetes, cadastra apartamentos e
responsáveis e envia alerta geral.

**Por que esta prioridade**: completa os três perfis; a portaria ainda pode usar o PWA no computador enquanto isso.

**Teste independente**: com o porteiro de plantão, registrar uma encomenda para o 804 com foto da câmera e ver o
morador avisado; com o síndico, publicar um aviso e conferir que o morador o recebe no app e no PWA.

**Cenários de aceite**:

1. **Dado** o porteiro no app, **então** encontra as funcionalidades de portaria das specs 001–005, com a mesma
   interface mínima.
2. **Dado** o registro de uma encomenda, **quando** o porteiro toca em foto, **então** usa a câmera do aparelho; a foto
   é reduzida antes de ser guardada, como no PWA.
3. **Dado** o síndico no app, **então** encontra as funcionalidades de síndico das specs 001–005.
4. **Dado** uma emergência com o app da portaria aberto, **então** a tela cheia aparece por cima de qualquer tela, como
   no PWA.

---

### História 5: Sem internet ou com internet ruim (Prioridade: P5)

O porteiro está na garagem, sem sinal. Ele abre o app e ainda consulta os códigos de entrega e os avisos que já tinha
visto. O que ele registrar sem internet fica guardado e é enviado quando a conexão volta, como no PWA.

**Por que esta prioridade**: o prédio tem pontos sem sinal e a portaria não pode parar.

**Teste independente**: com o modo avião ligado, abrir o app, consultar códigos do 804 e avisos já carregados; ver o
aviso de "sem internet"; desligar o modo avião e ver o app atualizar.

**Cenários de aceite**:

1. **Dado** o app aberto sem internet, **então** mostra os dados já carregados e avisa que está sem conexão.
2. **Dado** sem internet, **quando** a pessoa tenta algo que exige conexão (entrar, pedir código), **então** o app
   explica que precisa de internet, sem perder o que foi digitado.
3. **Dado** a conexão de volta, **então** o app atualiza os dados sozinho.

---

### História 6: Demonstração para clientes (Prioridade: P6)

O desenvolvedor mostra o Térreo a um síndico de outro prédio pelo app, com os dados de exemplo do Edifício
Taquaretinga, trocando entre morador, portaria e síndico sem precisar de código.

**Por que esta prioridade**: ajuda a vender o produto, mas não é usado pelos moradores do piloto.

**Teste independente**: abrir a versão de demonstração do app, entrar como responsável do 804, depois como porteiro e
como síndico, com os mesmos dados de exemplo do PWA de demonstração.

**Cenários de aceite**:

1. **Dado** a versão de demonstração, **então** ela tem os mesmos dados de exemplo e atalhos de entrada do PWA de
   demonstração, e mostra claramente que é demonstração.
2. **Dado** a versão que vai para os moradores, **então** ela não tem atalhos de entrada nem dados de exemplo.

---

### Casos-limite

- Letra do sistema no tamanho máximo: telas sem texto cortado nem sobreposto; o tamanho de letra do Térreo soma-se ao
  do sistema sem quebrar a tela.
- Leitor de tela (VoiceOver no iOS, TalkBack no Android) ligado: todo botão e ícone tem nome falado em pt, en ou es; a
  emergência é anunciada assim que aparece.
- Permissão de câmera negada: o porteiro registra a encomenda sem foto e vê como ativar a câmera.
- Permissão de microfone ou de reconhecimento de fala negada: o botão de ditar explica como ativar; digitar continua
  funcionando.
- Celular trocado ou app reinstalado: pede código de novo (sessão nova), como o PWA ao trocar de aparelho.
- Mesma pessoa conectada no app e no PWA: as duas sessões valem; sair de uma não derruba a outra.
- Versão do app muito antiga, sem suporte: o app avisa que precisa atualizar e leva à loja.
- Celular em modo silencioso ou "não perturbe": a emergência tenta tocar mesmo assim, onde o sistema permite; onde não
  permite, a notificação chega silenciosa e com destaque.
- Notificação de uma pessoa que saiu ou foi removida do apartamento: deixa de chegar naquele aparelho.
- Idioma do aparelho diferente de pt, en e es: o app usa português, como o PWA.
- Desbloqueio ao abrir ligado e o aparelho sem biometria cadastrada ou com falha: aceita a senha do celular; se o
  aparelho não tiver nenhum bloqueio, a preferência fica indisponível com a explicação.
- Desbloqueio ao abrir ligado e chega uma emergência: o botão de emergência do morador e a tela cheia da portaria
  aparecem sem esperar o desbloqueio.
- Tablet ou celular girado: o app fica na vertical no celular; no tablet o conteúdo ocupa uma coluna central de
  largura limitada, sem nada cortado.

## Requisitos *(obrigatório)*

### Requisitos funcionais

- **RF-001**: O Térreo DEVE ter um aplicativo para iOS e Android, distribuído pelas lojas, para os perfis morador,
  portaria e síndico, e manter o PWA funcionando para quem não instala.
- **RF-002**: O app DEVE oferecer as funcionalidades das specs 001 a 005, com as mesmas regras de negócio, permissões,
  validações e textos (pt, en, es) do PWA.
- **RF-003**: Regras de negócio, permissões, validações e textos DEVEM ter uma única definição usada pelos dois
  clientes; mudar uma regra muda o comportamento do app e do PWA juntos.
- **RF-004**: O app DEVE seguir a identidade visual "Portal" (símbolo, assinaturas, cores, fonte) e a organização dos
  mockups, com navegação e gestos de aplicativo de celular (barra de baixo, voltar do sistema, puxar para atualizar).
  O PWA DEVE passar para a mesma identidade (cores, ícones, manifesto, logos), e as cores DEVEM ter uma única
  definição usada pelos dois clientes, com contraste AA nas quatro aparências (claro, escuro e cada uma com alto
  contraste).
- **RF-005**: O app DEVE entrar sem senha (celular e código pelo WhatsApp) e manter a sessão no armazenamento protegido
  do aparelho, com expiração após 6 meses sem uso e revogação, como no PWA.
- **RF-006**: O app DEVE mostrar notificações do celular com o app fechado ou em segundo plano, respeitando as
  preferências de "Como receber" da spec 003, exceto emergência e alerta geral, que chegam a todos os destinatários
  definidos na spec 005, com som e vibração de alerta.
- **RF-007**: Tocar numa notificação DEVE abrir o app na tela do assunto.
- **RF-008**: Notificações NÃO DEVEM mostrar códigos de entrega nem outros dados pessoais de terceiros na tela
  bloqueada.
- **RF-009**: O app DEVE pedir as permissões do sistema (notificações, câmera, microfone/fala) só quando forem usadas
  pela primeira vez, explicando antes o motivo, e continuar funcionando quando negadas, com explicação de como ativar.
- **RF-010**: O app DEVE usar a câmera do aparelho para fotos (encomendas) e o reconhecimento de fala do aparelho para
  ditar, nos mesmos lugares do PWA.
- **RF-011**: O app DEVE mostrar os dados já carregados sem internet, avisar que está sem conexão e atualizar sozinho
  quando a conexão voltar, como o PWA.
- **RF-012**: O app DEVE respeitar o tamanho de letra do sistema e os leitores de tela do iOS e do Android, além das
  preferências próprias do Térreo (tamanho de letra, alto contraste, modo escuro), com contraste AA e alvos de toque de
  pelo menos 48 px.
- **RF-013**: O app DEVE detectar o idioma do aparelho (pt, en ou es, com português como padrão) e permitir trocá-lo,
  como o PWA.
- **RF-014**: Deve existir uma versão de demonstração do app com os dados de exemplo e os atalhos de entrada do PWA de
  demonstração; a versão dos moradores NÃO DEVE ter atalhos nem dados de exemplo.
- **RF-015**: O app DEVE avisar quando a versão instalada não for mais suportada e levar à loja para atualizar.
- **RF-016**: O app NÃO DEVE guardar dados pessoais além dos que o PWA guarda (sem CPF, nascimento ou documento de
  visitante), e os dados guardados no aparelho somem ao sair ou desinstalar.
- **RF-017**: Nesta spec o app DEVE usar dados locais no aparelho, como o PWA (Etapa 2); as notificações do celular
  nascem no próprio aparelho a partir desses dados e podem ser disparadas pelo painel de desenvolvimento. A entrega
  pelo servidor a outros aparelhos fica para a Etapa 3, sem mudar as telas.
- **RF-018**: Nesta spec o app DEVE ser distribuído só para teste interno (teste da Apple e teste fechado do Google
  Play); a publicação nas lojas públicas fica para o piloto (Etapa 4).
- **RF-019**: Libras no app fica fora desta spec; o app atende leitores de tela e o tamanho de letra do sistema.
- **RF-020**: O app DEVE oferecer a preferência "Pedir Face ID/digital ao abrir" (biometria ou senha do celular),
  desligada por padrão; quando ligada, pede o desbloqueio ao abrir e ao voltar depois de 5 minutos em segundo plano,
  sem nunca bloquear o pedido de emergência nem a tela cheia de emergência da portaria.
- **RF-021**: O app DEVE ser feito para celular na vertical; em tablet DEVE funcionar com o conteúdo numa coluna de
  largura limitada, sem telas próprias para tablet ou para a horizontal.

### Entidades principais

- **Aparelho**: o celular onde o app está instalado e conectado; pertence a uma pessoa e guarda a sessão dela. Recebe
  notificações enquanto a sessão vale.
- **Registro de notificação do aparelho**: o vínculo entre a pessoa, o aparelho e a permissão de notificação, usado
  para entregar avisos com o app fechado; some ao sair, ao ser removido do apartamento ou ao desinstalar.
- **Versão do app**: identifica a versão instalada e se ainda é suportada.
- As demais entidades (pessoa, apartamento, aviso, enquete, entrega, visitante, emergência, alerta geral etc.) são as
  das specs 001–005, sem mudança.

## Critérios de sucesso *(obrigatório)*

### Resultados mensuráveis

- **CS-001**: 100% das funcionalidades das specs 001–005 estão disponíveis no app nos três perfis, conferidas por um
  roteiro de validação cena a cena com o PWA.
- **CS-002**: Para as mesmas ações, o app e o PWA chegam ao mesmo resultado em 100% dos cenários de aceite das specs
  001–005 (mesmas regras, permissões e textos).
- **CS-003**: Um morador instala pelo convite de teste, entra e chega ao início em menos de 2 minutos, sem ajuda.
- **CS-004**: Com o app em segundo plano, a notificação de emergência disparada no aparelho aparece com som em menos
  de 5 segundos em 95% das tentativas (o tempo entre aparelhos, pelo servidor, é medido na Etapa 3).
- **CS-005**: O app abre na tela inicial em menos de 3 segundos num celular intermediário.
- **CS-006**: Todas as telas passam na verificação de acessibilidade com letra do sistema no máximo e leitor de tela
  ligado, sem texto cortado e com todos os controles nomeados, no iOS e no Android.
- **CS-007**: Sem internet, o porteiro consulta os códigos de entrega já carregados em 100% das tentativas.
- **CS-008**: Uma mudança de regra, de texto ou de cor feita uma vez aparece igual no app e no PWA, sem editar dois
  lugares.
- **CS-009**: Nenhuma tela do app ou do PWA mostra o mascote, as cores ou os ícones da identidade antiga.

## Premissas

- O app é o mesmo produto do PWA, não um produto diferente: nenhuma regra de negócio nova nasce nesta spec.
- Escopo: todas as funcionalidades das specs 001–005 nos três perfis, nesta spec, entregues por fases na ordem das
  histórias: entrar → morador → notificações → portaria e síndico → sem internet → demonstração.
- O app de desenvolvimento e o de demonstração têm um menu de desenvolvimento (no lugar do painel `/dev` do PWA) para
  disparar as simulações: código de entrega e "SOS" pelo WhatsApp, tarefas com horário e notificações.
- Celulares atendidos: versões do iOS e do Android dos últimos cerca de 5 anos, definidas no plano.
- O PWA continua com todas as funcionalidades; nada sai dele por causa do app.
- A spec 006 (participação) fica fora e será replanejada depois desta, para os dois clientes.
- Contas de desenvolvedor da Apple e do Google são responsabilidade do dono do projeto.
- Sinal fraco no prédio é comum na garagem e nos elevadores.
