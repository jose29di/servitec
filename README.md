# ServiTec

Herramienta empresarial para técnicos de campo — Inspecciones Eléctricas e Informes Técnicos PDF.  
**Offline-first**, arquitectura limpia, optimizado para tablet Android.

---

## Descripción

ServiTec permite a técnicos electricistas registrar inspecciones en sitio, documentar hallazgos con fotografías, responder checklists de verificación y generar informes técnicos profesionales en PDF. Soporta dos tipos de plantillas:

- **Levantamiento de Información** — informe técnico general con actividades, preguntas de inspección, hallazgos y conclusiones
- **Inspección SFV (Sistema Fotovoltaico)** — informe especializado con datos del sistema, cargas a respaldar, evidencias fotográficas, inspección técnica y conclusión de factibilidad

Toda la información se almacena localmente en SQLite y se sincroniza con **Turso** (libSQL) cuando hay conexión a internet.

---

## Permisos

La app solicita los siguientes permisos en Android:

| Permiso | Uso |
|---------|-----|
| `INTERNET` | Sincronización con Turso |
| `ACCESS_NETWORK_STATE` | Detectar conectividad |
| `CAMERA` | Captura de fotos de evidencias, hallazgos y firmas |
| `READ_EXTERNAL_STORAGE` | Seleccionar fotos de galería (Android ≤12) |
| `WRITE_EXTERNAL_STORAGE` | Guardar PDFs en Descargas (Android ≤10) |
| `MANAGE_EXTERNAL_STORAGE` | Acceso completo a almacenamiento |
| `READ_MEDIA_IMAGES` | Seleccionar fotos en Android 13+ |

---

## Stack Tecnológico

| Capa | Tecnología |
|------|-----------|
| Frontend | Flutter 3.44 / Dart 3.12 |
| State Management | Riverpod 3.3 |
| Base Local | Drift 2.34 + SQLite (WAL mode) |
| Base Remota | Turso (libSQL) vía HTTP API + Dio 5.8 |
| PDF | `pdf` 3.13 + `printing` 5.15 |
| Cámaras/Fotos | `image_picker` 1.2 |
| Sharing | `share_plus` 13.2 |
| Almacenamiento Seguro | `flutter_secure_storage` 10.3 |
| UUID | `uuid` 4.5 |

---

## Arquitectura

```
lib/
├── main.dart
├── app.dart                             # MaterialApp + onGenerateRoute (16 rutas)
│
├── core/
│   ├── constants/                       # AppColors, AppConstants
│   ├── errors/                          # Exceptions + Failures
│   └── utils/                           # Validators, Formatters, HashUtils, ResponsiveHelper
│
├── data/
│   ├── datasources/local/
│   │   ├── servitec_database.dart       # Drift DB (15 tablas, 13 DAOs, schema v8)
│   │   ├── tables/                      # Definiciones de tablas Drift
│   │   └── daos/                        # Data Access Objects
│   └── repositories/                    # 8 repositorios (Auth, Clientes, Informes, etc.)
│
├── domain/entities/                     # 8 entidades del dominio
│
├── presentation/
│   ├── screens/                         # 24 pantallas
│   │   ├── banco_sfv/                   # CRUD Evidencias, Cargas, Inspección SFV
│   │   ├── actividades/                 # CRUD banco de actividades
│   │   ├── preguntas/                   # CRUD banco de preguntas
│   │   ├── clientes/                    # Lista + Formulario clientes
│   │   └── informes/                    # Lista + Formulario + Equipo
│   ├── dialogs/                         # SignaturePadDialog
│   └── widgets/                         # Componentes reutilizables
│
├── services/
│   ├── turso_service.dart               # HTTP v2/pipeline para Turso
│   ├── pdf_generator_service.dart       # Motor PDF (Levantamiento + InspecciónSFV)
│   └── sync_service.dart                # Sincronización bidireccional
│
└── injection/
    └── dependency_injection.dart        # Providers Riverpod
```

---

## Pantallas (24)

| # | Pantalla | Descripción |
|---|----------|------------|
| 1 | SplashScreen | Auto-routing según sesión y configuración |
| 2 | HandshakeScreen | Configuración inicial Turso (URL + Token) |
| 3 | LoginScreen | Inicio de sesión con username + contraseña |
| 4 | RegistrationScreen | Registro de técnico (username + nombre) |
| 5 | HomeScreen | Menú principal con acceso a todas las secciones |
| 6 | ClientesListScreen | Lista de clientes con búsqueda |
| 7 | ClienteFormScreen | Crear/editar cliente con validación de documentos |
| 8 | InformesListScreen | Lista de informes propios con filtro por tipo |
| 9 | InformeFormScreen | Formulario completo de informe (~3500 líneas) |
| 10 | InformesEquipoScreen | Informes de otros técnicos (solo lectura) |
| 11 | ActividadesListScreen | CRUD banco de actividades |
| 12 | PreguntasListScreen | CRUD banco de preguntas con protección de eliminación |
| 13 | BancosMenuScreen | Menú de bancos SFV |
| 14 | BancoEvidenciasScreen | CRUD banco de evidencias SFV |
| 15 | BancoCargasScreen | CRUD banco de cargas SFV |
| 16 | BancoInspeccionScreen | CRUD banco de inspección SFV |
| 17 | EmpresaConfigScreen | Datos de empresa + personalización del informe |
| 18 | SyncPreferencesScreen | Preferencias de sincronización |
| 19 | PerfilTecnicoScreen | Datos del técnico (nombre, título, cédula, firma) |
| 20 | ManualScreen | Manual de usuario completo |
| 21 | AboutScreen | Acerca de / información del desarrollador |
| 22 | SyncPreferencesScreen | Configuración de sync y conexión Turso |
| 23 | - | Diálogos: firma digital, confirmaciones, etc. |
| 24 | - | Bottom sheets: compartir/guardar/abrir PDF |

---

## Plantillas de Informe

### Levantamiento de Información
- Actividades realizadas con observación
- Preguntas de inspección (6 tipos: Si/No, Cumple/No Cumple, Numérico, Texto Libre, Selección, Foto Obligatoria)
- Hallazgos y observaciones con fotos por actividad
- Conclusiones y recomendaciones
- Datos específicos dinámicos por tipo (Residencial/Comercial/Industrial)

### Inspección SFV
- Sistema propuesto (datos configurables)
- Inspección técnica (campos dinámicos desde banco o personalizados)
- Cargas a respaldar con potencia pico/nominal
- Evidencias fotográficas
- Conclusión técnica con factibilidad, adecuaciones y recomendaciones

---

## Validación de Documentos

| Tipo | Formato | Algoritmo |
|------|---------|-----------|
| RUC - Persona Natural | 13 dígitos, 3er dígito 0-5 | Mod-10 (Luhn) primeros 10 dígitos + termina 001 |
| RUC - Entidad Pública | 13 dígitos, 3er dígito = 6 | Mod-11 pesos [3,2,7,6,5,4,3,2] |
| RUC - Empresa Privada | 13 dígitos, 3er dígito = 9 | Mod-11 pesos [4,3,2,7,6,5,4,3] |
| Cédula | 10 dígitos | Mod-10 (Luhn) con provincia 01-24 |
| Pasaporte | 2-3 letras + 6-9 dígitos | Regex |

---

## PDF Generado

El informe PDF (A4) incluye:

**Encabezado de página:**
- Nombre de empresa + logo (centrado) + código de informe

**Sección DATOS GENERALES (3 columnas):**
- CLIENTE: nombre, documento, dirección, teléfono, email
- TÉCNICO: nombre, teléfono, email
- INFORME: tipo, fechas, motivo, atendido por

**Levantamiento (5 secciones):**
1. Encabezado del Informe
2. Descripción de Actividad (tabla + respuestas)
3. Hallazgos y Observaciones (con fotos)
4. Conclusiones y Recomendaciones
5. Datos Específicos (tabla dinámica)

**Inspección SFV (6 secciones):**
1. Datos Generales
2. Sistema Propuesto
3. Inspección Técnica
4. Cargas a Respaldar
5. Evidencias Fotográficas
6. Conclusión Técnica

**Sección final:**
- Firmas (técnico + cliente) con nombres
- Publicidad / footer personalizado (texto + imagen, opcional)
- Numeración de páginas

**Personalización desde configuración:**
- 5 temas de color predefinidos (Azul, Verde, Naranja, Burdeos, Gris)
- Texto suave (grises para lectura profesional) — toggle
- Logo de empresa en encabezado
- Footer con texto + imagen (activar/desactivar)

---

## Sincronización

- **Motor bidireccional** con Turso (libSQL vía HTTP API v2/pipeline)
- **Reglas:**
  - Datos maestros (clientes, actividades, preguntas, empresa, bancos SFV): bidireccional
  - Informes propios: upstream ONLY
  - Informes de equipo: downstream text-only (sin fotos)
- **Upload directo:** escanea tablas locales por registros no sincronizados, genera UUID si no tiene, sube vía upsert
- **Turso Pipeline v2:** args en formato tipado `[{"type":"text","value":"..."}]`
- **Manejo de errores:** violaciones UNIQUE/NOT NULL → registro marcado como sincronizado, errores reales → contador + detalles visibles en UI

---

## Base de Datos (15 Tablas, Schema v8)

| Tabla | Propósito |
|-------|-----------|
| `usuarios_tecnicos` | Técnicos (username + nombre + perfil + firma) |
| `clientes` | Clientes con validación de documentos |
| `sucursales_ubicaciones` | Sucursales por cliente |
| `banco_actividades` | Catálogo de actividades (31 predefinidas) |
| `banco_preguntas` | Catálogo de preguntas (17 predefinidas) |
| `banco_evidencias_sfv` | Catálogo de evidencias SFV (12 predefinidas) |
| `banco_cargas_sfv` | Catálogo de cargas SFV (15 predefinidas) |
| `banco_inspeccion_sfv` | Catálogo de campos inspección SFV (39 predefinidos) |
| `informes_tecnicos` | Informes (con tipo_plantilla, versionado) |
| `informe_actividades_detalles` | Actividades por informe |
| `informe_preguntas_respuestas` | Respuestas por informe |
| `datos_empresa_configuracion` | Configuración empresa + personalización |
| `sync_preferences` | Preferencias de sincronización |
| `cola_sincronizacion` | Cola de operaciones pendientes |
| `informes_equipo_cache` | Cache de informes de equipo |

---

## Datos Semilla

Al instalar por primera vez se crean automáticamente:

- **31 actividades** de inspección eléctrica
- **17 preguntas** de verificación (Eléctrico + Seguridad)
- **12 evidencias SFV** predefinidas
- **15 cargas SFV** con valores pico/nominal
- **39 campos de inspección SFV** (texto + dropdown)
- **1 cliente por defecto** con 3 sucursales
- **1 empresa por defecto** con datos genéricos

---

## Ejecutar

```bash
flutter pub get
dart run build_runner build    # regenerar .g.dart
flutter run
```

### Release APK

```bash
flutter build apk --release
# APK en: build/app/outputs/flutter-apk/app-release.apk
```

### Pruebas

```bash
flutter test          # 55 tests
flutter analyze       # 0 issues
```

---

## Configuración de Turso

1. Crear base de datos en [Turso](https://turso.tech)
2. Obtener URL (formato `libsql://...`) y Token JWT
3. En la app: `Menú > Sync` ingresar URL y Token
4. Probar conexión y guardar
5. Al iniciar por primera vez se puede omitir ("usar sin conexión")

---

## Desarrollador

**CodevNexus.tech** — Jose Luis Mejia Pluas

---

## Licencia

Propietario. Todos los derechos reservados.
