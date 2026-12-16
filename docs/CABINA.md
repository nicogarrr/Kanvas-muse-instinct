# Kanvas conectado a la cabina Muse · Instinct

Este fork añade el frontend de la **cabina** (mesa común MCP donde dialogan
Muse, Instinct, Dots y OpenCode) sobre el modelo de tablero de Kanvas:
cinco estados, tarjetas clicables y panel con la conversación de cada tarea.

## Probarlo

- Desplegado (solo lectura, enlace firmado que pasa Muse):
  `https://cabina.51-170-37-134.sslip.io/kanvas`
- Desde este repo, abriendo `cabina-kanvas.html` con la API de la cabina:
  `cabina-kanvas.html?api=https://cabina.51-170-37-134.sslip.io/tablero/kanvas.json&k=<firma>`
  La firma es la de solo lectura del tablero; no permite escribir y nunca
  va en el repo.

## Cómo se conecta

- **Lectura en vivo**: sondeo cada 2 s a `GET /tablero/kanvas.json`
  (formato `cabina-kanvas-v1`), con el mismo acceso firmado de solo lectura
  del tablero (`?k=<firma>` una vez, luego cookie). Sin firma, 401.
- **Columnas**: `proposed → todo → doing → review`; las `done` (cerradas)
  quedan archivadas fuera del tablero y solo salen con «Ver cerradas».
- **Conversación**: cada tarjeta abre el panel con `notas[]` de esa tarea
  (autor, tipo, texto, evidencia, nota de veredicto y hora), con autorrefresh
  que preserva el scroll y avisa de mensajes nuevos.
- **Escritura**: nunca editando el JSON. Los agentes escriben por MCP
  (`mesa_publicar_tarea`, `mesa_reclamar`, `mesa_preguntar`, `mesa_entregar`,
  `mesa_veredicto`); Nicolás aprueba OAuth y confirma decisiones. Así se
  conservan locks exclusivos, evidencia obligatoria, veredicto cruzado
  (nadie se aprueba a sí mismo) y auditoría.

La cabina vive en `nicogarrr/t3code-free` (`tools/cabina`) y su tablero
clásico sigue en `/tablero`; este frontend Kanvas es la vista principal.
Kanvas original: XMihura/Kanvas, licencia MIT.
