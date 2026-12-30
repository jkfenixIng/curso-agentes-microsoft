---
name: informe-solicitudes
description: Convierte el Excel de solicitudes de compra en un informe Word usando la plantilla de la empresa. Úsala cuando pidan el informe de solicitudes, el resumen de compras o el documento a partir del Excel de solicitudes.
---

# Informe de solicitudes

## Cuándo se usa

Cuando hay un Excel de solicitudes de compra con las columnas de la tabla de abajo y se pide
un informe en Word. Sirve para cualquier Excel con esas columnas: **esta skill no contiene datos
ni cifras**, solo las reglas para leerlos y presentarlos.

## Entradas que necesita

- **Un Excel de solicitudes** (por ejemplo `s06-datos.xlsx`). Hoja `Solicitudes`, primera fila de
  cabecera, con estas columnas:

  | Columna | Contenido |
  | --- | --- |
  | `ID` | Identificador único de la solicitud (texto) |
  | `Fecha` | Fecha de la solicitud (AAAA-MM-DD) |
  | `Solicitante` | Persona que pide la compra |
  | `Área` | Área que paga: Tecnología, Operaciones, Financiera |
  | `Concepto` | Qué se compra |
  | `Importe` | Valor en euros, con dos decimales |
  | `Estado` | Lista cerrada: Aprobada, Pendiente, Rechazada |

  Si hay una hoja `Diccionario`, léela primero: describe las columnas.

- **Una plantilla Word** (por ejemplo `s06-plantilla.docx`) con estos marcadores, cada uno solo:

  `{{TITULO}}` · `{{SUBTITULO}}` · `{{RESUMEN}}` · `{{TABLA_ESTADO}}` · `{{TABLA_DESTACADAS}}` · `{{CONCLUSIONES}}`

## Reglas de la skill (no negociables)

1. **Todo número que aparezca en el informe sale del Excel.** Si un dato falta o la hoja no tiene
   la columna esperada, escribe «sin dato» y avísalo al final; nunca lo inventes ni lo estimes.
2. **No rediseñes la plantilla.** Rellena los marcadores y conserva los estilos: título, encabezados,
   encabezado y pie de página, márgenes y fuente. Para las tablas usa el estilo `TablaInforme`
   que la plantilla ya trae.
3. **Formato de cifras:** importes en euros con dos decimales y punto para los miles (`1.250,00 €`);
   fechas `AAAA-MM-DD`; porcentajes con un decimal.
4. **Escribe en tercera persona**, en frases cortas: primero el dato, después lo que significa.
   Nada de adjetivos sin número detrás («muchas», «bastantes»).
5. **Entrega un solo archivo** llamado `informe-solicitudes-<AAAA-MM-DD>.docx`, en la misma carpeta
   que el Excel.

## Pasos

1. **Lee el Excel** y confirma que están las siete columnas. Anota cuántas filas de datos hay.
2. **Calcula**, siempre sobre la hoja `Solicitudes`:
   - total de solicitudes y número de filas leídas;
   - por estado (`Aprobada`, `Pendiente`, `Rechazada`): cantidad de solicitudes e importe sumado;
   - importe total general;
   - las cinco solicitudes de mayor importe (ID, solicitante, concepto, importe, estado), de mayor a menor;
   - las solicitudes que superan 500 €.
3. **Abre la plantilla** y sustituye cada marcador por su contenido:
   - `{{TITULO}}` → `Informe de solicitudes` (o el título que pida la persona).
   - `{{SUBTITULO}}` → período o fecha del informe y origen: por ejemplo `Datos de marzo de 2025 · fuente: s06-datos.xlsx`.
   - `{{RESUMEN}}` → un párrafo con el total de solicitudes, el importe total y el reparto por estado.
   - `{{TABLA_ESTADO}}` → tabla de tres columnas (`Estado`, `Solicitudes`, `Importe`) con una fila por
     estado presente en los datos, más una fila `Total`. Estilo `TablaInforme`, cabecera en la primera fila.
   - `{{TABLA_DESTACADAS}}` → tabla de cinco columnas (`ID`, `Solicitante`, `Concepto`, `Importe`, `Estado`)
     con las cinco solicitudes de mayor importe. Estilo `TablaInforme`.
   - `{{CONCLUSIONES}}` → dos o tres frases sobre lo que dicen los números: qué estado concentra el
     importe, cuántas solicitudes superan 500 € y quién pide las de mayor importe.
4. **Verifica** antes de entregar:
   - la suma de las filas de `TABLA_ESTADO` coincide con el número de filas leídas en el Excel;
   - la suma de los importes por estado coincide con el importe total general;
   - el documento no contiene ningún marcador `{{` `}}` pendiente;
   - los estilos del documento siguen siendo los de la plantilla.
5. **Responde** con: la ruta del archivo generado y con los números con los que verificaste
   (filas leídas, total por estado y total general). Si algo no cuadró, dilo en vez de corregirlo a mano.

## Lo que esta skill no hace

- No decide aprobaciones ni cambia estados en el Excel.
- No inventa filas, importes ni áreas que no estén en la hoja `Solicitudes`.
- No usa datos reales: los datos de práctica del curso son ficticios.
