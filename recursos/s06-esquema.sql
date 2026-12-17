-- Esquema de ejemplo para la ruta C (SQLite 3).
-- Uso recomendado (sin instalar nada; usa el módulo sqlite3 de Python):
--   python -c "import sqlite3,pathlib;c=sqlite3.connect('datos.db');c.executescript(pathlib.Path('recursos/s06-esquema.sql').read_text(encoding='utf-8'));c.commit()"
-- Se puede aplicar dos veces: las tablas usan IF NOT EXISTS y las filas INSERT OR IGNORE.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS solicitudes (
  id              TEXT PRIMARY KEY,               -- identificador (S-001, E-001...)
  solicitante     TEXT NOT NULL,
  descripcion     TEXT,
  importe         REAL DEFAULT 0,                 -- en practica; para dinero real usa centimos enteros
  estado          TEXT CHECK (estado IN ('Pendiente','Aprobada','Rechazada','Escalada','Error')) DEFAULT 'Pendiente',
  fecha_creacion  TEXT NOT NULL,                  -- ISO: AAAA-MM-DD o AAAA-MM-DD HH:MM
  fecha_decision  TEXT,
  responsable     TEXT,
  comentario      TEXT,
  origen          TEXT,
  notificado_en   TEXT                             -- NULL hasta que el flujo avisa; evita avisos repetidos
);

CREATE TABLE IF NOT EXISTS bitacora (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  solicitud TEXT NOT NULL REFERENCES solicitudes(id),
  accion    TEXT NOT NULL,
  quien     TEXT NOT NULL,
  cuando    TEXT NOT NULL,
  resultado TEXT
);

-- Bandeja de entrada/salida para el patron de cola sin webhook: la escribe el harness,
-- la procesa el flujo y el harness lee la respuesta.
CREATE TABLE IF NOT EXISTS bandeja (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  peticion    TEXT NOT NULL,
  estado      TEXT CHECK (estado IN ('Pendiente','Procesada','Error')) DEFAULT 'Pendiente',
  respuesta   TEXT,
  creado_en   TEXT NOT NULL,
  procesado_en TEXT
);

-- Una misma accion puede repetirse en otra ocasion (dos Aprobar, dos Reintento):
-- la unicidad incluye el momento para permitir la repeticion y frenar duplicados exactos.
CREATE UNIQUE INDEX IF NOT EXISTS ux_bitacora ON bitacora(solicitud, accion, cuando);

INSERT OR IGNORE INTO solicitudes (id, solicitante, descripcion, importe, estado, fecha_creacion, responsable, origen) VALUES
 ('E-001','Ana Torres','Monitor 27 pulgadas',189.00,'Aprobada','2025-02-03','Luis Pardo','Correo'),
 ('E-002','Luis Pardo','Silla ergonomica',320.50,'Pendiente','2025-02-05','Marta Ruiz','Teams'),
 ('E-003','Marta Ruiz','Licencias de software',1250.00,'Pendiente','2025-02-05','Comite de compras','Formulario'),
 ('E-004','Ana Torres','Teclado inalambrico',75.00,'Rechazada','2025-02-06','Luis Pardo','Correo'),
 ('E-005','Carlos Vega','Curso de seguridad',640.00,'Aprobada','2025-02-07','Marta Ruiz','Teams');

INSERT OR IGNORE INTO bitacora (solicitud, accion, quien, cuando, resultado) VALUES
 ('E-001','Crear solicitud','Ana Torres','2025-02-03 09:12','ok'),
 ('E-001','Aprobar','Luis Pardo','2025-02-04 11:40','ok'),
 ('E-004','Rechazar','Luis Pardo','2025-02-07 08:05','stock existente');
