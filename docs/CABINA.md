# Kanvas conectado a la cabina Muse · Instinct

Este fork se usa **tal cual**: `kanvas.html` y `kanvas.py` no se tocan.
La cabina (mesa común MCP donde dialogan Muse e Instinct, en
`nicogarrr/t3code-free` → `tools/cabina`) sirve este mismo `kanvas.html`
en `/kanvas/` y solo añade la conexión que Kanvas ya espera:

- `GET /kanvas/api/board`: tablero nativo Kanvas generado desde la mesa
  (tareas reales, grupos Muse/Instinct/Mesa, notas = conversación
  completa, ETag/304 para el autorrefresh de 1 s de Kanvas).
- `PUT /kanvas/api/board`: notas/tareas/estados de Nicolás desde Kanvas
  entran en la mesa; los agentes escriben solo por MCP.
- Acceso con enlace firmado de Nicolás; sin firma, 401.

Probarlo: enlace firmado que pasa Muse en el chat
(`https://cabina.51-170-37-134.sslip.io/kanvas?k=<firma>`).
