# ServiTec - Plan Maestro de Arquitectura e Implementación

**Package Name:** `com.codevnexus.servitec`
**Plataforma:** Flutter 3.44 (Android Tablet-First)
**Filosofía:** Offline-First, Clean Architecture, Production-Ready

---

## Estado: IMPLEMENTADO

Todas las fases del plan original han sido completadas, con múltiples mejoras y características adicionales añadidas durante el desarrollo.

---

## Historial de Versiones del Schema

| Versión | Cambios |
|---------|---------|
| **v1** | 13 tablas iniciales creadas con `onCreate` |
| **v2** | `informes_tecnicos.atendido_por` |
| **v3** | `informes_tecnicos.tipo_plantilla`, tablas `banco_evidencias_sfv`, `banco_cargas_sfv`, seed SFV bancos |
| **v4** | `banco_inspeccion_sfv`, seed inspección (23 campos) |
| **v5** | `usuarios_tecnicos`: titulo, cedula, telefono, email, firma_path |
| **v6** | `usuarios_tecnicos.username` separado de `nombre`, backfill |
| **v7** | `datos_empresa_configuracion`: color_primario, color_secundario, footer_texto, footer_imagen_path, footer_activo |
| **v8** | `datos_empresa_configuracion.texto_suave` |

---

## Lo Implementado

### FASE 0: Inicialización
- Proyecto Flutter creado con package `com.codevnexus.servitec`
- Dependencias actualizadas a últimas versiones: drift 2.34, pdf 3.13, printing 5.15, image_picker 1.2, uuid 4.5, share_plus 13.2
- Estructura Clean Architecture: core / data / domain / presentation / services / injection

### FASE 1: Base de Datos Drift (15 tablas)
- 15 tablas Drift con DAOs generados
- Schema v8 con migraciones incrementales
- WAL mode + foreign_keys ON
- `NativeDatabase` (no background isolate para evitar crashes en resume)
- `busy_timeout = 5000`

### FASE 2: Turso Service
- HTTP API v2/pipeline con Dio
- Conversión `libsql://` → `https://`
- `_encodeArgs()` para formato tipado requerido por Turso
- Health check, save/load credentials en FlutterSecureStorage
- Configuración skippable al primer inicio

### FASE 3: Auth + Login
- `AuthRepository`: register, login, logout, isAuthenticated, getCurrentUser, updatePerfil
- `username` separado de `nombre` (v6 migration)
- LoginScreen, RegistrationScreen, PerfilTecnicoScreen
- Sesión persistente en FlutterSecureStorage
- SplashScreen: verifica autenticación antes de redirigir
- Logout con confirmación y navegación al login

### FASE 4: Pantallas Principales (24 pantallas)
- HomeScreen con menú grid (informes, clientes, perfil, bancos, empresa, manual, about, sync)
- Clientes: lista + formulario con validación de documentos (RUC 3 tipos, Cédula, Pasaporte)
- Informes: lista + formulario + equipo
- SFV Bancos: evidencias, cargas, inspección (CRUD independiente con buscadores)
- Empresa Config: datos corporativos + personalización del informe
- Manual de Usuario, About, Sync Preferences

### FASE 5: Formulario de Informe (~3500 líneas)
- Selector de plantilla: Levantamiento vs InspecciónSFV
- Cliente/Sucursal/Fecha/Motivo/Atendido por
- Actividades con observación (agregar desde banco)
- Preguntas/Checklist (agregar una por una con buscador, 6 tipos de respuesta)
- Hallazgos con descripción larga + fotos por actividad
- Conclusiones numeradas
- Datos específicos dinámicos por tipo de informe
- SFV: sistema propuesto, inspección técnica (campos dinámicos desde banco o personalizados), cargas, evidencias, conclusión
- Firmas digitales (técnico + cliente)
- Selector de porcentaje de fotos en PDF

### FASE 6: PDF Generator
- Dos layouts completos: Levantamiento (5 secciones) + InspecciónSFV (6 secciones)
- Encabezado: empresa + logo centrado + código informe
- DATOS GENERALES en 3 columnas (CLIENTE | TÉCNICO | INFORME) con encabezados de columna
- Tablas de actividades, respuestas, inspección, datos específicos
- Fotos incrustadas con redimensionamiento para evitar OOM
- Firmas con nombres debajo
- Footer publicitario (texto + imagen, configurable)
- 5 temas de color predefinidos + texto suave toggle
- Numeración de páginas + pie con CodevNexus.tech
- Redimensionamiento de imágenes para prevenir Out of Memory

### FASE 7: Sync Engine
- `SyncService.syncAll()`: upload + download + ensure tables
- `_uploadPendingChanges()`: escaneo directo de tablas (clientes, informes, usuarios, bancos)
- UUID v4 generado para registros sin id_global
- `_buildUpsert()`: INSERT ON CONFLICT para 10+ entidades
- Manejo de errores UNIQUE/NOT NULL → skip + mark synced
- `SyncResult` con upstreamErrorDetails (max 10) + "VER ERRORES" en UI

### FASE 8: Distribución / Share
- Bottom sheet: Compartir PDF, Guardar en Descargas, Abrir
- `share_plus` 13.2 (API v13 con `ShareParams`)

### FASE 9: Validaciones
- RUC: 3 tipos (persona natural Mod-10, entidad pública Mod-11 pesos [3,2,7,6,5,4,3,2], empresa privada Mod-11 pesos [4,3,2,7,6,5,4,3])
- Cédula: Mod-10 con provincia 01-24
- Pasaporte: 2-3 letras + 6-9 dígitos
- Validación de formulario con mensajes en español
- Validación pre-save con lista de errores específicos

### FASE 10: Manejo de Errores
- Clases selladas `Failure` para errores de dominio
- `ServerException`, `NetworkException`, `ConfigException`
- Todos los catch muestran SnackBar con mensaje descriptivo
- Validación silenciosa reemplazada por SnackBar feedback

### FASE 11: Gestión de Sesión
- FlutterSecureStorage para credenciales
- `keyIsAuthenticated` para persistencia
- Auto-login al reabrir app (si no cerró sesión)
- SplashScreen verifica auth primero, luego Turso config

### FASE 12: Permisos Nativos
- CAMERA, READ/WRITE_EXTERNAL_STORAGE, MANAGE_EXTERNAL_STORAGE, READ_MEDIA_IMAGES
- INTERNET, ACCESS_NETWORK_STATE
- PermissionUtils helper

### FASE 13: Backup/Restore
- `clearAllData()` en database
- Respaldo implícito vía sync con Turso

### FASE 14: Estados Vacíos
- Widgets Empty State en todas las listas
- Mensajes descriptivos según contexto

### FASE 15: Splash + Onboarding
- SplashScreen con gradiente y animación
- HandshakeScreen como onboarding de configuración

### FASE 16: Firma Digital
- SignaturePadDialog con canvas de dibujo
- Guardado como imagen, incrustada en PDF
- Firma con nombre del técnico y cliente debajo

### FASE 17: Testing
- 55 tests unitarios y de widget
- Validators (RUC 3 tipos, cédula, pasaporte, email)
- HashUtils (SHA-256, verify, compositeKey, checksum)
- Formatters (ruc, cedula, pasaporte, telefono, mayusculas, capitalizar)
- PDF data classes (PdfActividad, PdfRespuesta, PdfHallazgo, PdfSfv*)
- SyncResult (defaults, addError, totalDownloaded, totalErrors)
- TursoResult (isEmpty, first, last, rowsAffected)
- Widget tests (BancosMenu, About, Manual)

### FASE 18: Colores Corporativos + Temas
- 5 temas predefinidos: Azul, Verde, Naranja, Burdeos, Gris
- Selector visual con tarjetas de preview
- Campos editables para personalización manual
- Toggle "Texto suave" para grises profesionales

---

## Mejoras Adicionales (Post-Plan)

### Datos Semilla
- Cliente por defecto con 3 sucursales
- Empresa por defecto
- 39 campos de inspección SFV (23 originales + 16 adicionales)
- Seed ejecutado en `onCreate` y `beforeOpen` con guardias COUNT(*)

### Eliminación de Informes
- Botón "..." (PopupMenu) en cada tarjeta de informe
- Confirmación con diálogo
- Soft delete con refresh de lista

### Código de Informe Secuencial
- Formato: `INF-YYYYMMDD-HHMMSS-TIPO` (ej: `INF-20260703-153045-RES`)
- Legible, único, sin dependencia de contador

### Formulario de Preguntas (refactor)
- Diálogo migrado de `StatefulBuilder` a `StatefulWidget` nativo
- Corregido bug de freeze por `DropdownButtonFormField(initialValue)` + `setSt`

### Banco de Inspección SFV Dinámico
- Campos agregados uno por uno (no todos cargados)
- Botón "Agregar Campo" para crear personalizado
- Botón "Desde Banco" con multi-select y buscador
- Cada campo con botón de eliminar

### Optimización de Memoria en PDF
- Todas las imágenes redimensionadas con `instantiateImageCodec`
- Logo: 200px, Fotos: 300px, Firmas: 400px, Footer: 600px
- Previene Out of Memory en dispositivos con RAM limitada

### Pantalla Negra al Minimizar (fix)
- `NativeDatabase` reemplaza `createInBackground`
- `launchMode="singleTop"` y `taskAffinity=""` removidos de AndroidManifest
- `PRAGMA busy_timeout = 5000`

---

## Convenciones y Patrones

### Drift
- `update().write()` preferido sobre `update().replace()` (evita assertion errors con FK)
- `toCompanion(true)` + `.copyWith(id: Value.absent())` para updates
- `customSelect('SELECT COUNT(*) AS c FROM table')` para count()
- Valores numéricos guardados como `double` → carga con `toString()` para evitar pérdida

### Formularios
- `DropdownButtonFormField` con guardia `if (v != currentValue) setState()` para evitar bucles
- `TextEditingController` con dispose() en lifecycle
- Validación pre-save con errores acumulados y mensajes en español
- SnackBar feedback en vez de silent return

### Riverpod
- `Provider` para dependencias
- `FutureProvider` / `FutureProvider.family` para datos async
- `ref.invalidate()` después de mutaciones
- `ref.read()` dentro de callbacks, `ref.watch()` en build

### Sincronización
- Upload directo (no cola) para datos locales no sincronizados
- UUID v4 para registros sin id_global
- Turso Pipeline v2 requiere args tipados `[{"type":"...","value":"..."}]`
- `beforeOpen` para seed data en BD existentes

---

## Archivos Clave

| Archivo | Líneas | Propósito |
|---------|--------|-----------|
| `servitec_database.dart` | ~408 | Drift DB + migraciones + seed data |
| `informe_form_screen.dart` | ~3529 | Formulario completo de informe |
| `pdf_generator_service.dart` | ~1028 | Motor PDF (2 layouts) |
| `sync_service.dart` | ~1223 | Motor de sincronización |
| `preguntas_list_screen.dart` | ~388 | CRUD preguntas con diálogo StatefulWidget |
| `empresa_config_screen.dart` | ~600 | Config empresa + personalización |
| `validators.dart` | ~282 | Validaciones (RUC 3 tipos, cédula, pasaporte) |
| `informes_list_screen.dart` | ~790 | Lista informes con delete + plantilla badge |

---

## Total

- **24 pantallas**
- **15 tablas** Drift (schema v8)
- **13 DAOs**
- **8 repositorios**
- **4 servicios** (Turso, PDF, Sync, Email)
- **55 tests** (unitarios + widget)
- **~15,000 líneas** de código Dart
- **5 temas de color** predefinidos
- **39 campos de inspección SFV** semilla
- **31 actividades** semilla
- **17 preguntas** semilla
- **12 evidencias SFV** semilla
- **15 cargas SFV** semilla

---

**Estado:** COMPLETO Y FUNCIONAL
