-- ============================================================
-- ServiTec - Datos iniciales (Seed Data)
-- Fecha: 2026-06-26
-- Version: 1.0.0
-- ============================================================
-- Datos predeterminados para el banco de actividades
-- y banco de preguntas. Se ejecutan despues del schema inicial.
-- ============================================================

-- ============================================================
-- BANCO DE ACTIVIDADES PREDEFINIDAS
-- ============================================================
INSERT OR IGNORE INTO banco_actividades (id_global, descripcion_actividad, is_global, created_at)
VALUES
    -- INSPECCION VISUAL
    (lower(hex(randomblob(16))), 'Inspeccion visual general de la instalacion electrica', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Inspeccion visual de tablero de distribucion principal', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Inspeccion visual de tableros secundarios', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Inspeccion visual del transformador', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Inspeccion visual de acometida electrica', 1, datetime('now')),

    -- MEDICIONES
    (lower(hex(randomblob(16))), 'Medicion de tension con multímetro', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de corriente con pinza amperimetrica', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de factor de potencia', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de resistencia de puesta a tierra', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de THD (Distorsion Armonica Total)', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de continuidad de conductores', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de iluminacion (Luxometro)', 1, datetime('now')),

    -- PROTECCIONES
    (lower(hex(randomblob(16))), 'Prueba de interruptores termomagneticos', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Prueba de interruptores diferenciales', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Verificacion de protecciones contra descargas atmosfericas', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Verificacion de sistema de puesta a tierra', 1, datetime('now')),

    -- CABLEADO
    (lower(hex(randomblob(16))), 'Inspeccion de cableado y conexiones', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Verificacion de calibre de conductores', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Inspeccion de canaletas y bandejas portacables', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Verificacion de identificacion de conductores', 1, datetime('now')),

    -- EQUIPOS
    (lower(hex(randomblob(16))), 'Prueba de motor electrico', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Prueba de UPS/Inversor de potencia', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Prueba de grupo electrigen', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Prueba de sistema fotovoltaico', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Prueba de sistema de iluminacion de emergencia', 1, datetime('now')),

    -- DOCUMENTACION
    (lower(hex(randomblob(16))), 'Captura fotografica de evidencias', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Elaboracion de diagrama unifilar', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Registro de datos de placas de equipos', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Medicion de Distancia de cableado (m)', 1, datetime('now')),

    -- SEGUIMIENTO
    (lower(hex(randomblob(16))), 'Recomendacion de mejora identificada', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'No conformidad detectada', 1, datetime('now')),
    (lower(hex(randomblob(16))), 'Observacion adicional', 1, datetime('now'));

-- ============================================================
-- BANCO DE PREGUNTAS PREDEFINIDAS
-- ============================================================

-- CATEGORIA: ELECTRICO - TABLERO
INSERT OR IGNORE INTO banco_preguntas (id_global, categoria, subcategoria, descripcion_pregunta, tipo_respuesta, norma_referencia, es_obligatoria, orden_display, aplicable_tipos_informe, is_global, created_at)
VALUES
    (lower(hex(randomblob(16))), 'Electrico', 'Tablero',
     'El tablero de distribucion cuenta con protecciones diferencial (interruptor diferencial)?',
     'Si/No', 'RETIE Art. 5.2.1', 1, 1,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Tablero',
     'Los interruptores termomagneticos estan correctamente dimensionados para las cargas?',
     'Si/No', 'RETIE Art. 4.3', 1, 2,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Tablero',
     'El tablero cuenta con proteccion contra sobretension (SPD)?',
     'Si/No', 'RETIE Art. 5.4', 1, 3,
     '["Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Tablero',
     'Existe puente neutro-tierra en el tablero de distribucion?',
     'Si/No', 'NOM-001-SEDE', 1, 4,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Tablero',
     'Cuantos tableros de distribucion (TD) se encontraron en la instalacion?',
     'Numerico', null, 1, 5,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

-- CATEGORIA: ELECTRICO - MEDICIONES
    (lower(hex(randomblob(16))), 'Electrico', 'Mediciones',
     'Cual es la corriente nominal medida por fase (L1, L2, L3)?',
     'Numerico', 'IEEE 141', 1, 10,
     '["Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Mediciones',
     'Cual es el factor de potencia (cos fi) medido?',
     'Numerico', 'IEEE 141', 1, 11,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Mediciones',
     'Cual es la Distorsion Armonica Total (THD) medida?',
     'Numerico', 'IEEE 519', 1, 12,
     '["Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Mediciones',
     'Cual es la resistencia de puesta a tierra medida (Ohmios)?',
     'Numerico', 'IEEE 142-2007', 1, 13,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

-- CATEGORIA: ELECTRICO - TRANSFORMADOR
    (lower(hex(randomblob(16))), 'Electrico', 'Transformador',
     'Cual es la potencia del transformador en KVA?',
     'Numerico', null, 1, 20,
     '["Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Electrico', 'Transformador',
     'El transformador esta en buen estado visual (sin fugas, sin ruido excesivo)?',
     'Si/No', null, 1, 21,
     '["Comercial","Industrial"]', 1, datetime('now')),

-- CATEGORIA: MECANICO
    (lower(hex(randomblob(16))), 'Mecanico', 'General',
     'Se requiere perforar pared o ceramica para cableado?',
     'Si/No', null, 1, 30,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Mecanico', 'General',
     'Se requiere instalacion de varilla de puesta a tierra?',
     'Si/No', 'RETIE', 1, 31,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Mecanico', 'General',
     'Cual es la distancia estimada de cableado en metros (inversor a TD)?',
     'Numerico', null, 0, 32,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

-- CATEGORIA: SEGURIDAD
    (lower(hex(randomblob(16))), 'Seguridad', 'Instalacion',
     'La instalacion cuenta con sistema de puesta a tierra conforme a norma?',
     'Si/No', 'RETIE', 1, 40,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Seguridad', 'Instalacion',
     'Existe riesgo de contacto accidental con partes energizadas?',
     'Si/No', 'NOM-001-SEDE', 1, 41,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

-- CATEGORIA: AMBIENTAL
    (lower(hex(randomblob(16))), 'Ambiental', 'Ubicacion',
     'El area de instalacion del equipo (inversor/baterias) tiene ventilacion adecuada?',
     'Si/No', null, 1, 50,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now')),

    (lower(hex(randomblob(16))), 'Ambiental', 'Ubicacion',
     'El area de instalacion esta protegida contra humedad o inundaciones?',
     'Si/No', null, 1, 51,
     '["Residencial","Comercial","Industrial"]', 1, datetime('now'));

-- ============================================================
-- FIN DEL SEED DATA
-- ============================================================
-- Total actividades: 31
-- Total preguntas: 17
-- ============================================================
