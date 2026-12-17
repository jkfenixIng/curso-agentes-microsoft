# Curso interactivo: agentes y automatización en Microsoft

Sitio estático de una sola página para dictar un curso práctico de **8 sesiones de 2 horas + una nivelación de 90 minutos** sobre agentes de IA y automatización en el entorno Microsoft, con tres rutas según las licencias disponibles y un canal de avisos configurable.

No tiene backend, ni base de datos, ni dependencias: es un `index.html` con su CSS y JavaScript dentro, más la carpeta `recursos/` con los datos de práctica.

## Qué incluye

- **Nivelación y 8 sesiones** en tarjetas que se abren en un modal con cuatro pestañas: Concepto, Laboratorio, Repaso y Reto y entregable. Cada sesión termina con lo que hay que preparar para la siguiente y un entregable con criterio de aceptación.
- **Tres rutas de licencias** (se elige en la página y se guarda en el navegador):
  - **A** · licencias completas: Power Automate Premium + Copilot Studio.
  - **B** · Microsoft 365 base + harness de agentes (sin Premium ni Copilot Studio).
  - **C** · sin nada de Microsoft: n8n, SQLite y un harness gratuito.
  Cada ruta cambia títulos, pasos de laboratorio, repaso, puesta a punto y requisitos.
- **Canal de avisos** configurable: Teams, correo o registro en tabla/archivo, con la sustitución exacta en los laboratorios que avisan.
- **Sesiones bloqueadas por código** para que el estudiante no se adelante; cada sesión queda disponible para repasar una vez desbloqueada (se guarda en `localStorage`).
- **Comprobaciones** con respuesta validada contra los datos de `recursos/` (16 bloques, aceptan redacción natural como «3 avisos» o «cuarenta y dos»).
- **Recursos descargables** desde la propia página: los enlaces apuntan a `recursos/...`.

## Estructura

```
index.html                 todo el curso (CSS y JS incluidos)
recursos/
  README.md                índice de los datos de práctica y cómo importarlos
  s02-adjunto-ejemplo.txt  adjunto de ejemplo
  s02-destinatarios.csv    destinatarios (uno sin destino a propósito)
  s03-solicitudes-ejemplo.csv   8 solicitudes con estados distintos
  s03-solicitudes-300.csv       300 filas para el reto de concurrencia
  s04-documentos/          seis documentos (uno marcado como obsoleto)
  s04-documentos.zip       los seis en un zip
  s06-esquema.sql          esquema SQLite (solicitudes, bitacora, bandeja)
  s07-checklist-12-controles.md
  s08-plantilla-runbook.md
```

## Desplegar en Vercel

1. Importa este repositorio en Vercel (Add New → Project → Import Git Repository).
2. Framework Preset: **Other**. No hay comando de build ni carpeta de salida que configurar: la raíz del repo ya tiene `index.html`.
3. Deploy. La página queda en `https://<proyecto>.vercel.app/`.

También funciona tal cual en Netlify, Cloudflare Pages o GitHub Pages, y en local con doble clic en `index.html` (en local los botones de descarga pueden no funcionar en todos los navegadores; sí funcionan cuando se sirve por http/https).

## Para el facilitador

- Los **códigos de desbloqueo** están al inicio del `<script>` de `index.html`, en el objeto `CODES` (`s1`: `MAPA1`, `s2`: `FLUJO2`, `s3`: `APRUEBA3`, `s4`: `AGENTE4`, `s5`: `ACCION5`, `s6`: `DATOS6`, `s7`: `GOBIERNO7`, `s8`: `FINAL8`) y hay un código maestro `PROFE2025` que abre todas. La sesión 00 (nivelación) está abierta. Al ser un repositorio público, los códigos son visibles en el código: cámbialos por cohorte si no quieres que se puedan saltar.
- El **progreso, la ruta, el canal y las sesiones desbloqueadas** se guardan solo en el navegador del estudiante (`localStorage`); no viajan a ningún servidor.
- Las comprobaciones de la página validan los datos leídos de `recursos/`; que el flujo o el agente funcionó se demuestra con el historial de ejecución.

## Datos de práctica

Todos los datos son ficticios. No uses información real ni credenciales personales en los laboratorios. El detalle de formatos (CSV con coma y punto decimal, esquema SQLite con `INSERT OR IGNORE`) está en `recursos/README.md`.
