-- ============================================================
-- Tabla de control de migraciones
-- Se ejecuta PRIMERO para controlar versiones de schema
-- ============================================================

CREATE TABLE IF NOT EXISTS schema_migrations (
    version INTEGER PRIMARY KEY,
    nombre TEXT NOT NULL,
    descripcion TEXT,
    executed_at TEXT NOT NULL DEFAULT (datetime('now')),
    checksum TEXT -- Hash del archivo SQL para verificar integridad
);

-- Marcar version 001 como ejecutada si la tabla ya existia
-- (solo para installs existentes)
-- INSERT OR IGNORE INTO schema_migrations (version, nombre, descripcion)
-- VALUES (1, '001_initial_schema', 'Schema inicial - 13 tablas');
