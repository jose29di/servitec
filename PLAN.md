# ServiTec - Plan Maestro de Arquitectura e Implementación

**Package Name:** `com.codevnexus.servitec`  
**Versión App:** 1.1.0+2  
**Schema DB:** v9  
**Plataforma:** Flutter 3.44 (Android Tablet-First)  
**Filosofía:** Offline-First, Clean Architecture, Production-Ready

---

## Estado: COMPLETO Y FUNCIONAL

Todas las 18 fases del plan original implementadas + mejoras adicionales.

---

## Historial de Schema

| Versión | Migración |
|---------|-----------|
| **v1** | 13 tablas iniciales (`onCreate`) |
| **v2** | `informes_tecnicos.atendido_por` |
| **v3** | `informes_tecnicos.tipo_plantilla`, tablas `banco_evidencias_sfv`, `banco_cargas_sfv` |
| **v4** | `banco_inspeccion_sfv` (23 campos semilla) |
| **v5** | `usuarios_tecnicos`: titulo, cedula, telefono, email, firma_path |
| **v6** | `usuarios_tecnicos.username` separado de `nombre` + backfill |
| **v7** | `datos_empresa_configuracion`: color_primario, color_secundario, footer_texto, footer_imagen_path, footer_activo |
| **v8** | `datos_empresa_configuracion.texto_suave` |
| **v9** | `datos_empresa_configuracion.validar_documentos` |

---

## Fases Implementadas

### FASE 0: Inicialización
- Flutter project `com.codevnexus.servitec`
- Dependencias: drift 2.34, pdf 3.13, printing 5.15, image_picker 1.2, uuid 4.5, share_plus 13.2
- Clean Architecture: core / data / domain / presentation / services / injection

### FASE 1: Base de Datos Drift (15 tablas, 13 DAOs)
- Schema v9 con migraciones incrementales protegidas (`_addColumnSafe`)
- WAL mode + `PRAGMA foreign_keys = ON` + `busy_timeout = 5000`
- `NativeDatabase` (sin background isolate — evita crash en resume)

### FASE 2: Turso Service
- HTTP API v2/pipeline + Dio 5.8
- Conversión `libsql://` → `https://`
- `_encodeArgs()` para formato tipado
- Configuración skippable al primer inicio

### FASE 3: Auth + Login + Sesión
- `AuthRepository`: register, login, logout, isAuthenticated, getCurrentUser
- `username` separado de `nombre` (v6)
- Login/Registration/PerfilTecnico
- Sesión persistente (`FlutterSecureStorage` + `keyIsAuthenticated`)
- SplashScreen: auth primero, luego Turso config
- Logout con confirmación → navega a `/login`

### FASE 4: 24 Pantallas
- HomeScreen (grid menú), Clientes (lista + form), Informes (3 pantallas)
- SFV Bancos (4 pantallas CRUD), Actividades (CRUD), Preguntas (CRUD)
- EmpresaConfig, SyncPreferences, PerfilTecnico, Manual, About
- SignaturePadDialog, bottom sheets PDF

### FASE 5: Formulario de Informe (~3500 líneas)
- Selector Levantamiento vs InspecciónSFV
- Cliente/Sucursal/Fecha/Motivo/AtendidoPor
- Actividades (desde banco), Preguntas (buscador individual, 6 tipos)
- Hallazgos (descripción larga + fotos), Conclusiones (numeradas)
- Datos específicos dinámicos por tipo
- SFV: sistema propuesto, inspección técnica dinámica (agregar/eliminar campos desde banco o personalizados), cargas, evidencias, conclusión
- Firmas digitales, selector % fotos

### FASE 6: PDF Generator (~1000 líneas)
- Dos layouts: Levantamiento (5 secciones) + InspecciónSFV (6 secciones)
- Header: empresa + logo centrado + código
- DATOS GENERALES 3 columnas optimizadas (sin etiquetas repetidas)
- Tablas: actividades, respuestas, inspección, datos específicos
- Fotos redimensionadas (previene OOM): logo 200px, fotos 300px, firmas 400px, footer 600px
- Firmas con nombres debajo (técnico + quien atendió)
- Footer publicitario: texto + imagen (configurable, toggle)
- 5 temas de color + texto suave
- Pie de página: CodevNexus.tech

### FASE 7: Sync Engine
- `SyncService.syncAll()`: upload + download + ensure tables
- `_uploadPendingChanges()`: escaneo directo de tablas
- UUID v4 para registros sin id_global
- `_buildUpsert()`: INSERT ON CONFLICT
- `SyncResult` con `upstreamErrorDetails` (max 10)

### FASE 8: Share / Distribución
- Bottom sheet: Compartir (share_plus 13.2), Guardar, Abrir

### FASE 9: Validaciones
- **RUC 3 tipos:** persona natural (Mod-10, termina 001), entidad pública (Mod-11, pesos [3,2,7,6,5,4,3,2]), empresa privada (Mod-11, pesos [4,3,2,7,6,5,4,3,2])
- **Cédula:** Mod-10 + provincia 01-24 + tercer dígito ≤ 5
- **Pasaporte:** Regex 2-3 letras + 6-9 dígitos
- Toggle global para activar/desactivar validación desde Configuración
- Validación pre-save con lista de errores en español

### FASE 10: Manejo de Errores
- `Failure`, `ServerException`, `NetworkException`, `ConfigException`
- SnackBar feedback en vez de silent return

### FASE 11: Gestión de Sesión
- `FlutterSecureStorage` para credenciales y auth
- Auto-login al reabrir app

### FASE 12: Permisos
- CAMERA, READ/WRITE_EXTERNAL_STORAGE, MANAGE_EXTERNAL_STORAGE, READ_MEDIA_IMAGES
- INTERNET, ACCESS_NETWORK_STATE

### FASE 13: Backup/Restore
- `clearAllData()`, respaldo implícito vía sync

### FASE 14: Estados Vacíos
- Widgets Empty State en todas las listas

### FASE 15: Splash + Onboarding
- SplashScreen con gradiente, HandshakeScreen

### FASE 16: Firma Digital
- Canvas de dibujo, guardado como imagen, incrustada en PDF

### FASE 17: Testing
- 55 tests (validators, hash, formatters, PDF classes, sync result, turso result, widgets)

### FASE 18: Colores + Temas
- 5 temas predefinidos con tarjetas visuales
- Campos editables para personalización manual
- Toggle texto suave

---

## Mejoras Adicionales (Post-Plan)

### Datos Semilla
- Cliente por defecto + 3 sucursales, empresa por defecto
- 39 campos inspección SFV (23 originales + 16 adicionales)
- Guardias `COUNT(*)` en `onCreate` y `beforeOpen`

### Eliminación de Informes
- Botón `...` (PopupMenu) → "Eliminar" con confirmación

### Código de Informe Secuencial
- `INF-YYYYMMDD-HHMMSS-TIPO` (legible, único)

### Refactor Preguntas
- Diálogo migrado de `StatefulBuilder` a `StatefulWidget` nativo
- Fix de freeze por `DropdownButtonFormField(initialValue)` + `setSt`

### Inspección SFV Dinámica
- Campos agregados uno por uno (no todos cargados)
- "Agregar Campo" (personalizado) + "Desde Banco" (multi-select con buscador)

### Fix Pantalla Negra (minimizar/resume)
- `NativeDatabase` reemplaza `createInBackground`
- Removido `launchMode="singleTop"` y `taskAffinity=""`
- `busy_timeout = 5000`

### Fix Out of Memory (PDF)
- Todas las imágenes redimensionadas con `dart:ui instantiateImageCodec`

### Fix Migraciones (SQLite ALTER TABLE)
- `_addColumnSafe()` con try-catch para columnas que ya existen
- Boolean columns usan SQL crudo `INTEGER NOT NULL DEFAULT 1`

### Fix Validador RUC Empresa Privada
- 9 coeficientes `[4,3,2,7,6,5,4,3,2]` (antes 8), verificador dinámico por `pesos.length`

### Fix Validador Cédula
- Tercer dígito ≤ 5 (rechaza cédulas con dígito 7,8,9)

---

## Archivos Clave

| Archivo | Líneas | Propósito |
|---------|--------|-----------|
| `servitec_database.dart` | ~420 | DB + migraciones + seed data |
| `informe_form_screen.dart` | ~3529 | Formulario completo de informe |
| `pdf_generator_service.dart` | ~1028 | Motor PDF (2 layouts) |
| `sync_service.dart` | ~1223 | Motor de sincronización |
| `preguntas_list_screen.dart` | ~388 | CRUD preguntas + diálogo StatefulWidget |
| `empresa_config_screen.dart` | ~620 | Config empresa + personalización |
| `validators.dart` | ~330 | Validaciones documentos (RUC 3 tipos, cédula, pasaporte) |
| `informes_list_screen.dart` | ~790 | Lista informes + delete + plantilla badge |

---

## Totales

- **24 pantallas** · **15 tablas** (schema v9) · **13 DAOs** · **8 repositorios** · **4 servicios**
- **55 tests** (unitarios + widget) · **~15,000 líneas** código Dart
- **5 temas** de color · **39 campos SFV** · **31 actividades** · **17 preguntas** · **12 evidencias** · **15 cargas**
- **3 tipos RUC** validados · **3 sucursales** semilla · **1 cliente** semilla · **1 empresa** semilla
