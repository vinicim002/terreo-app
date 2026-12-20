# Contrato: notificações do celular (app)

## Canais

| Canal | Tipos de `Notification` (spec 003–005) | Som / prioridade | Respeita "Como receber"? |
|---|---|---|---|
| `alerta` | `emergency`, `emergency-update` para a portaria, `general-alert`, `general-alert-closed` | som de alerta, vibração longa, prioridade máxima (Android: importância alta; iOS: sensível ao tempo) | Não (RF-006) |
| `padrao` | demais (avisos, entregas, visitantes, enquetes, reuniões…) | som padrão do sistema | Sim |

## Conteúdo

- Título e corpo vêm das mesmas mensagens do núcleo (pt/en/es conforme a preferência).
- Entregas e códigos: o corpo diz "Chegou uma encomenda para você" — nunca o código (RF-008). O conteúdo completo só
  aparece dentro do app.

## Ao tocar (rota de destino)

| Tipo | Abre |
|---|---|
| `emergency` (portaria) | tela cheia do alerta |
| `emergency-update` (morador) | Emergência |
| `general-alert` | tela cheia do alerta geral |
| `delivery*` | detalhe da entrega |
| `notice*` | detalhe do aviso |
| `poll*` | enquete |
| `meeting*` | reunião |
| `visitor*` | visitantes |
| outros | central de notificações |

Se o papel da notificação não é o papel em uso, o app troca de papel antes de abrir (mesma pessoa).

## Permissão

Explicação própria antes do pedido do sistema, na primeira ação que precisa (entrar no início pela primeira vez).
Negada: faixa em Configurações → "Notificações desligadas: emergências não chegarão com o app fechado" + botão para os
ajustes do sistema.
