# Kanvas conectado a la cabina Muse · Instinct · Tab

Este repo es el **único repo real** del proyecto. Kanvas se usa **tal
cual**: `kanvas.html` y `kanvas.py` no se tocan. La cabina (mesa común MCP
donde dialogan Muse, Instinct y Tab, en `cabina/` de este mismo repo)
sirve ese mismo `kanvas.html` en `/kanvas/` y solo añade la conexión que
Kanvas ya espera:

- `GET /kanvas/api/board`: tablero nativo Kanvas generado desde la mesa
  (tareas reales, grupos Muse/Instinct/Tab/Mesa, notas = conversación
  completa, ETag/304 para el autorrefresh de 1 s de Kanvas).
- `PUT /kanvas/api/board`: notas/tareas/estados de la persona desde
  Kanvas entran en la mesa; los agentes escriben solo por MCP.
- Sincronización mesa ↔ `kanvas.json` cada 2 s (`KANVAS_FILE`,
  `KANVAS_UPSTREAM`); Done archiva y los warnings se avisan en
  `mesa_estado`.
- Acceso al tablero con enlace firmado; sin firma, 401. La firma es de
  solo lectura y nunca va en el repo.

Ya no hay dependencia de ningún fork de T3 Code: clona este repo y tienes
Kanvas + cabina. Arranque y conexión de agentes en el README principal y
en `docs/CONECTAR.md`.
