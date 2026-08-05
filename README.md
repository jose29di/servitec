# ServiTec

Herramienta empresarial para técnicos de campo — Inspecciones Eléctricas e Informes Técnicos PDF.  
**Offline-first**, arquitectura limpia, optimizado para tablet Android.  
**Versión:** 1.2.0+3 · **Schema DB:** v9

---

## Descripción

ServiTec permite a técnicos electricistas registrar inspecciones en sitio, documentar hallazgos con fotografías, responder checklists de verificación y generar informes técnicos profesionales en PDF. Soporta dos tipos de plantillas:

- **Levantamiento de Información** — informe técnico general con actividades, preguntas de inspección, hallazgos y conclusiones
- **Inspección SFV (Sistema Fotovoltaico)** — informe especializado con datos del sistema, mediciones de carga, evidencias fotográficas, inspección técnica y conclusión de factibilidad

Toda la información se almacena localmente en SQLite y se sincroniza con **Turso** (libSQL) cuando hay conexión a internet.

---

## Permisos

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

## Novedades v1.2.0

- **Cliente sin identificación** — toggle en formulario de cliente permite crear sin RUC/Cédula/Pasaporte cuando se desconoce el documento
- **Fotos en almacenamiento permanente** — las fotos de evidencias se copian a `evidencias_fotos/` dentro del directorio de la app, ya no dependen del cache temporal del ImagePicker
- **Corrección de imágenes en PDF** — eliminado bug que descartaba fotos >= 500 KB; ahora todas las imágenes se renderizan en el informe
- **Nombre del cliente en lista de informes** — cada tarjeta muestra `Cliente: {nombre}` y `Ubicacion: {direccion sucursal}` sin necesidad de entrar al detalle
- **PDF: "Cargas a Respaldar" renombrado a "Mediciones de Carga"**

---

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

## Screenshots

Las capturas de pantalla deben guardarse en la carpeta `screenshots/` con los siguientes nombres:

| Archivo | Descripcion |
|---------|------------|
| `01-login.jpeg` | Pantalla de inicio de sesion |
| `02-menu.jpeg` | Menu principal (HomeScreen) |
| `03-lista-informes.jpeg` | Lista de informes tecnicos con cliente y ubicacion |
| `04-formulario-informe.jpeg` | Formulario de creacion/edicion de informe |
| `05-pdf-generado.jpeg` | PDF generado (vista previa) |
| `06-lista-clientes.jpeg` | Lista de clientes con busqueda |
| `07-sin-documento.jpeg` | Cliente creado sin documento de identidad |

```markdown
![Login](screenshots/01-login.jpeg)
![Menu](screenshots/02-menu.jpeg)
![Informes](screenshots/03-lista-informes.jpeg)
```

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
│   │   ├── servitec_database.dart       # Drift DB (15 tablas, 13 DAOs, schema v9)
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
| 22-24 | Diálogos | Firma digital, confirmaciones, bottom sheets PDF |

---

## Validación de Documentos Ecuatorianos

| Tipo | Formato | Algoritmo | Detalle |
|------|---------|-----------|---------|
| RUC - Persona Natural | 13 dígitos, 3er dígito 0-5 | Mod-10 (Luhn) | Primeros 10 dígitos = cédula. Termina en 001 |
| RUC - Entidad Pública | 13 dígitos, 3er dígito = 6 | Mod-11 | Pesos [3,2,7,6,5,4,3,2], verificador posición 9 |
| RUC - Empresa Privada | 13 dígitos, 3er dígito = 9 | Mod-11 | Pesos [4,3,2,7,6,5,4,3,2], verificador posición 10 |
| Cédula | 10 dígitos, 3er dígito 0-5 | Mod-10 (Luhn) | Provincia 01-24, tercer dígito ≤ 5 |
| Pasaporte | 2-3 letras + 6-9 dígitos | Regex | `^[A-Za-z]{2,3}\d{6,9}$` |

**Toggle en Configuración:** Se puede activar/desactivar la validación de documentos desde `Configuración > Personalización del Informe`.

---

## Plantillas de Informe

### Levantamiento de Información (5 secciones)
1. Encabezado — Datos del cliente, técnico, informe
2. Descripción de Actividad — Tabla de actividades + respuestas de inspección
3. Hallazgos y Observaciones — Items enumerados (a, b, c...) con fotos
4. Conclusiones y Recomendaciones — Lista numerada
5. Datos Específicos — Tabla dinámica según tipo (Residencial/Comercial/Industrial)

### Inspección SFV (6 secciones)
1. Datos Generales — Cliente, técnico, informe
2. Sistema Propuesto — Datos configurables del sistema
3. Inspección Técnica — Campos dinámicos (desde banco o personalizados)
4. Mediciones de Carga — Equipos con potencia pico/nominal + fotos
5. Evidencias Fotográficas — Imágenes con descripción
6. Conclusión Técnica — Factibilidad, adecuaciones, recomendaciones

---

## PDF Generado (A4)

**Encabezado:** Nombre empresa + logo (centrado) + código informe

**DATOS GENERALES** (3 columnas optimizadas): CLIENTE \| TÉCNICO \| INFORME

**Firmas:** Firma Técnico + Firma Cliente con nombres debajo

**Footer publicitario:** Texto + imagen (configurable, toggle activar/desactivar)

**Personalización:**
- 5 temas de color: Azul, Verde, Naranja, Burdeos, Gris
- Campos editables para personalizar colores manualmente
- Toggle "Texto suave" (grises para lectura profesional)
- Logo de empresa en encabezado

**Optimización de memoria:** Imágenes redimensionadas antes de incrustar (logo 200px, fotos 300px, firmas 400px) previniendo Out of Memory en dispositivos con RAM limitada.

---

## Base de Datos (15 Tablas, Schema v9)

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
| `datos_empresa_configuracion` | Config empresa + personalización (v9) |
| `sync_preferences` | Preferencias de sincronización |
| `cola_sincronizacion` | Cola de operaciones pendientes |
| `informes_equipo_cache` | Cache de informes de equipo |

### Schema Versions

| v | Cambios |
|---|---------|
| 1 | 13 tablas iniciales |
| 2 | `informes_tecnicos.atendido_por` |
| 3 | `informes_tecnicos.tipo_plantilla`, `banco_evidencias_sfv`, `banco_cargas_sfv` |
| 4 | `banco_inspeccion_sfv` |
| 5 | `usuarios_tecnicos`: titulo, cedula, telefono, email, firma_path |
| 6 | `usuarios_tecnicos.username` separado de `nombre` |
| 7 | `datos_empresa_configuracion`: color_primario, color_secundario, footer_texto, footer_imagen_path, footer_activo |
| 8 | `datos_empresa_configuracion.texto_suave` |
| 9 | `datos_empresa_configuracion.validar_documentos` |

---

## Datos Semilla (al instalar)

- 31 actividades de inspección eléctrica
- 17 preguntas de verificación (Eléctrico + Seguridad)
- 12 evidencias SFV predefinidas
- 15 cargas SFV con valores pico/nominal
- 39 campos de inspección SFV (dropdown + texto)
- 1 cliente por defecto con 3 sucursales
- 1 empresa por defecto con datos genéricos

---

## Sincronización (Offline-first)

- Motor bidireccional con Turso vía HTTP API v2/pipeline
- **Upload directo:** escanea tablas por registros no sincronizados, genera UUID si no tiene
- **Downstream:** datos maestros (clientes, bancos, empresa) + informes de equipo (text-only)
- **Turso Pipeline v2:** args tipados `[{"type":"text","value":"..."}]`
- **Manejo de errores:** UNIQUE/NOT NULL → skip + mark synced; errores reales → contador + "VER ERRORES"

---

## Ejecutar

```bash
flutter pub get
dart run build_runner build
flutter run
```

### Release

```bash
flutter build apk --release
# APK: build/app/outputs/flutter-apk/app-release.apk
```

### Pruebas

```bash
flutter test          # 55 tests
flutter analyze       # 0 issues
```

---

## Configuración de Turso

1. Crear BD en [Turso](https://turso.tech)
2. Obtener URL (`libsql://...`) y Token JWT
3. En la app: Menú > Sync > ingresar URL y Token
4. Probar conexión y guardar
5. Al iniciar por primera vez se puede omitir ("usar sin conexión")

---

## Desarrollador

**CodevNexus.tech** — Jose Luis Mejia Pluas
