# Recursos de práctica · Curso de agentes y automatización

Datos de ejemplo para los laboratorios y retos. No están incrustados en el HTML a propósito:
son archivos para entregar al estudiante cuando no tenga datos propios.

| Archivo | Se usa en | Para qué |
| --- | --- | --- |
| `s01-tareas.csv` | Sesión 01 · laboratorio y reto | Cinco tareas con su disparador y la columna `tipo` vacía para clasificar (R, I o P). Necesario en local o en las rutas A/B; en n8n Cloud las tareas van en el código del laboratorio |
| `s02-adjunto-ejemplo.txt` | Sesión 02 · laboratorio | Correo de prueba con un adjunto real que guardar |
| `s03-solicitudes-ejemplo.csv` | Sesión 03 · laboratorio y reto, sesión 05 · laboratorio | Nueve solicitudes con estados distintos (la novena, S-009, en estado Escalada). En la ruta C hace falta en local; en n8n Cloud las filas van en el código |
| `s04-documentos/` y `s04-documentos.zip` | Sesión 04 · laboratorio | Seis documentos de ejemplo para el agente; uno está obsoleto a propósito. El zip los entrega de una sola vez |
| `s06-datos.xlsx` | Sesión 06 · laboratorio y reto | Veinte solicitudes de compra ficticias en la hoja `Solicitudes` (ID, Fecha, Solicitante, Área, Concepto, Importe, Estado) y el significado de cada columna en la hoja `Diccionario` |
| `s06-plantilla.docx` | Sesión 06 · laboratorio y reto | Plantilla del informe con estilos propios (título, encabezados, encabezado y pie, tabla `TablaInforme`) y marcadores `{{TITULO}}`, `{{SUBTITULO}}`, `{{RESUMEN}}`, `{{TABLA_ESTADO}}`, `{{TABLA_DESTACADAS}}` y `{{CONCLUSIONES}}` que el agente rellena |
| `s06-skill.zip` y `s06-skill/SKILL.md` | Sesión 06 · laboratorio y reto | Skill `informe-solicitudes`: las reglas para leer el Excel y rellenar la plantilla. No trae datos ni cifras: por eso sirve para cualquier Excel con esas columnas |
| `s06-esquema.sql` | Sesiones 03 y 05 · ruta C | Esquema SQLite: solicitudes, bitácora y cola de bandeja (ya no es el ejercicio de la sesión 06) |
| `s07-checklist-12-controles.md` | Sesión 07 · laboratorio | Lista de doce controles para marcar estado y notas |
| `s08-plantilla-runbook.md` | Sesión 08 · laboratorio | Plantilla del runbook de una página |

## Cómo usarlos

- **SharePoint / Excel** (rutas A y B): abre el CSV, guarda como `.xlsx` o importa la lista. La primera fila es la cabecera.
- **SQLite** (ruta C, sesiones 03 y 05): `python -c "import sqlite3,pathlib;c=sqlite3.connect('datos.db');c.executescript(pathlib.Path('recursos/s06-esquema.sql').read_text(encoding='utf-8'));c.commit()"` (no hace falta instalar el CLI de sqlite3)
- **Sesión 06 (Excel → Word con una skill)**: descarga los tres archivos en la misma carpeta, descomprime `s06-skill.zip` (deja la carpeta `informe-solicitudes/` con su `SKILL.md`) y pide al agente que aplique esa skill al Excel usando la plantilla. El resultado es `informe-solicitudes-<fecha>.docx` en esa misma carpeta. La plantilla funciona en cualquier Word; el Excel en cualquier hoja de cálculo.
- **n8n** (ruta C): «Email Trigger (IMAP)» o «Local File Trigger» para disparar; «IF» para la condición; «Read/Write Files from Disk» para copiar el adjunto; «Edit Fields (Set)» o «Code» para armar nombres; «SQLite» para estado y cola; el aviso por SMTP, Slack, Telegram o archivo.
- Los datos son ficticios. No uses información real ni credenciales personales en los laboratorios.


Los datos de la sesión 06 son ficticios y no contienen nada real: veinte solicitudes de compra de tres áreas (Tecnología, Operaciones y Financiera) con estado Aprobada, Pendiente o Rechazada. El agente no los conoce de antemano: los lee del Excel al ejecutar la skill.

El esquema `s06-esquema.sql` usa `INSERT OR IGNORE` (se puede aplicar dos veces sin error) y trae cinco filas de ejemplo con ids `E-001` a `E-005` para que no choquen con los ids `S-001`… del CSV (`s03-solicitudes-ejemplo.csv`) al importarlo en la misma base.

## Formato de los CSV

Los dos archivos de solicitudes (el de 8 filas y el de 300) usan las 10 columnas de la tabla `solicitudes` de `s06-esquema.sql`, así que se pueden importar directos.

Los archivos usan **coma como separador** y **punto como decimal** (`189.00`, no `189,00`), para que
se abran igual en Excel, SharePoint, SQLite y n8n sin descuadrar columnas. La primera fila es la cabecera.

## Comprobaciones de la página

Los laboratorios y retos con un resultado verificable contra los datos (sesiones 02 a 07) traen un bloque **Comprobación**: el estudiante escribe el resultado
que obtuvo con su herramienta (sea Power Automate, n8n o un script) y la página lo valida contra el
valor que sale de estos recursos. Al ser los mismos datos para todas las rutas, el resultado esperado
es el mismo sea cual sea la herramienta.

## Publicar la página (opcional)

El HTML y esta carpeta son estáticos: se pueden subir tal cual a **Vercel**, **Netlify** o
**GitHub Pages** sin configuración ni build. Sube el HTML y la carpeta `recursos/` en el mismo
nivel; los enlaces de la sección «Recursos de práctica» de la página apuntan a `recursos/...`
y funcionan en cuanto la página se sirve por http(s).

Si se entrega en local (doble clic al HTML), los enlaces de descarga no funcionan en todos los
navegadores: en ese caso se comparte la carpeta `recursos/` directamente.

## Descarga desde la página

Cada laboratorio que necesita datos muestra un botón **Descargar** con el archivo exacto que
usa esa sesión (y solo ese). En la sesión 04 el botón entrega `s04-documentos.zip`.
