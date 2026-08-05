import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive_helper.dart';

class ManualScreen extends StatelessWidget {
  const ManualScreen({super.key});

  static const _sections = [
    _Section(
      icon: Icons.cloud_done,
      title: 'Configuracion Inicial',
      content: '''
1. Al iniciar por primera vez, configure la conexion con Turso (base de datos remota).
2. Ingrese la URL (ej: libsql://su-base.turso.io) y el token de API.
3. Pruebe la conexion y guarde.
4. Puede omitir la configuracion y usar la app sin conexion ("Saltar configuracion").
5. Registre un usuario tecnico con username y nombre completo.
6. Complete los datos del tecnico (Menu > Datos del Tecnico) incluyendo firma digital.
7. Configure los datos de la empresa (Menu > Datos de Empresa).''',
    ),
    _Section(
      icon: Icons.description,
      title: 'Informes Tecnicos',
      content: '''
- Para crear un informe presione el boton flotante "+" o Menu > Informes Tecnicos.
- Seleccione la plantilla: "Levantamiento" o "InspeccionSFV" (sistema fotovoltaico).
- Seleccione un cliente (el tipo de informe se deriva automaticamente del cliente).
- Complete los datos generales: fecha de visita, motivo, atendido por.
- Valide que los campos obligatorios esten completos antes de guardar: la app le indicara que falta.
- El codigo del informe es automatico: INF-AAAAMMDD-HHMMSS-TIPO (ej: INF-20260703-153045-RES).

Levantamiento:
- Seleccione actividades desde el banco.
- Agregue preguntas individualmente con el buscador.
- Complete hallazgos con descripcion larga y fotos.
- Agregue conclusiones una por una.
- Complete los datos especificos segun el tipo de cliente.

Inspeccion SFV:
- Sistema Propuesto: datos tecnicos del sistema.
- Inspeccion Tecnica: agregue campos uno por uno (desde banco o personalizados).
- Cargas a Respaldar: equipos con potencia pico/nominal + foto.
- Evidencias Fotograficas: imagenes con titulo y descripcion.
- Conclusion Tecnica: factibilidad, adecuaciones, recomendaciones.

Para todo informe:
- Capture fotos desde camara o galeria.
- Agregue firmas digitales del tecnico y cliente.
- Genere el PDF desde la lista de informes (icono PDF).
- Comparta, guarde o abra el PDF desde el menu inferior.
- Elimine informes desde el boton "..." en cada tarjeta (con confirmacion).''',
    ),
    _Section(
      icon: Icons.people,
      title: 'Clientes',
      content: '''
- Gestion de clientes con validacion de documentos ecuatorianos:
  * RUC persona natural (13 digitos, Mod-10, termina 001)
  * RUC entidad publica (13 digitos, 3er digito=6, Mod-11)
  * RUC empresa privada (13 digitos, 3er digito=9, Mod-11)
  * Cedula (10 digitos, Mod-10, provincia 01-24, 3er digito 0-5)
  * Pasaporte (2-3 letras + 6-9 digitos)
- La validacion se puede desactivar desde Datos de Empresa > Personalizacion.
- Cada cliente puede tener multiples sucursales/ubicaciones.
- El tipo de cliente determina el tipo de informe.
- Al instalar ya existe un cliente por defecto con 3 sucursales.''',
    ),
    _Section(
      icon: Icons.storage,
      title: 'Bancos de Datos',
      content: '''
Los bancos almacenan datos maestros configurables:

- Actividades: 31 actividades de inspeccion pre-cargadas.
- Preguntas: 17 preguntas con 6 tipos de respuesta (Si/No, Cumple/NoCumple, Numerico, TextoLibre, Seleccion, FotoObligatoria).
- Evidencias SFV: 12 plantillas de evidencias fotograficas.
- Cargas SFV: 15 equipos/cargas con valores pico y nominal.
- Inspeccion SFV: 39 campos de inspeccion (dropdown + texto).

Cada banco permite crear, editar y eliminar items. Hay proteccion de borrado: no se puede eliminar un item si esta siendo usado en algun informe. Al editar preguntas o campos de inspeccion, el dialogo valida que los campos obligatorios esten completos. Los bancos se sincronizan bidireccionalmente con Turso.''',
    ),
    _Section(
      icon: Icons.picture_as_pdf,
      title: 'Generacion de PDF',
      content: '''
El PDF se genera en formato A4 con dos layouts:

LEVANTAMIENTO (5 secciones):
1. Encabezado del Informe
2. Descripcion de Actividad (tabla + respuestas)
3. Hallazgos y Observaciones (con fotos)
4. Conclusiones y Recomendaciones
5. Datos Especificos (tabla segun tipo)

INSPECCION SFV (6 secciones):
1. Datos Generales (3 columnas: CLIENTE | TECNICO | INFORME)
2. Sistema Propuesto
3. Inspeccion Tecnica (campos dinamicos)
4. Cargas a Respaldar
5. Evidencias Fotograficas
6. Conclusion Tecnica

Elementos comunes:
- Encabezado con logo de empresa (centrado) + codigo de informe
- Firmas con nombres debajo (tecnico + quien atendio)
- Footer publicitario: texto + imagen (configurable)
- Pie de pagina: CodevNexus.tech + numero de pagina + version
- Las fotos se optimizan automaticamente para evitar errores de memoria
- Los campos vacios no se muestran en el PDF''',
    ),
    _Section(
      icon: Icons.palette,
      title: 'Personalizacion del Informe',
      content: '''
En Datos de Empresa > Personalizacion del Informe puede configurar:

- Logo de la empresa: seleccione una imagen desde la galeria.
- Tema del informe: 5 temas predefinidos (Azul, Verde, Naranja, Burdeos, Gris).
  Al seleccionar un tema se cargan automaticamente los colores.
  Puede modificar los colores manualmente.
- Texto suave: activelo para usar tonos grises profesionales en vez de negro puro.
- Footer publicitario: active/desactive, escriba un texto y cargue una imagen.
  Aparece al final del PDF, despues de las firmas.
- Validar documentos: active/desactive la validacion de RUC, cedula y pasaporte.
  Util si necesita ingresar documentos sin validacion aritmetica.

Los cambios se guardan localmente y se aplican a todos los informes generados.''',
    ),
    _Section(
      icon: Icons.sync,
      title: 'Sincronizacion',
      content: '''
- La aplicacion funciona 100% offline: todos los datos se guardan en SQLite local.
- La sincronizacion con Turso es manual desde el boton de sync en la barra superior.
- Datos maestros: sincronizacion BIDIRECCIONAL.
- Informes propios: solo SUBIDA (nunca descarga de otros dispositivos).
- Informes del equipo: solo descarga (texto, sin imagenes).
- Al crear datos sin conexion, quedan marcados para sincronizar.
- Si hay errores, aparece el boton "VER ERRORES" con el detalle.
- El badge muestra cuantos cambios locales estan pendientes.''',
    ),
    _Section(
      icon: Icons.account_circle,
      title: 'Perfil del Tecnico',
      content: '''
- Configure sus datos: nombre, titulo profesional, cedula, telefono, email.
- El username es su identificador de inicio de sesion (no editable).
- Capture su firma digital (usada en todos los PDFs que genere).
- Su nombre aparece en la seccion DATOS DEL TECNICO y bajo la firma.''',
    ),
    _Section(
      icon: Icons.business,
      title: 'Datos de Empresa',
      content: '''
- Razon social, RUC, direccion, telefonos, email, sitio web.
- Representante legal y firma autorizada.
- Email de salida para reportes.
- Personalizacion del informe (logo, temas, colores, footer, texto suave).
- Toggle para activar/desactivar validacion de documentos.
- Al instalar ya existe una empresa por defecto configurada.''',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manual de Usuario'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context),
            tooltip: 'Buscar en el manual',
          ),
        ],
      ),
      body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
    );
  }

  Widget _buildPhoneLayout() => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _sections.length,
        itemBuilder: (ctx, i) => _SectionCard(section: _sections[i]),
      );

  Widget _buildTabletLayout() => ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: (_sections.length / 2).ceil(),
        itemBuilder: (ctx, row) => Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _SectionCard(section: _sections[row * 2])),
              if (row * 2 + 1 < _sections.length)
                const SizedBox(width: 16),
              if (row * 2 + 1 < _sections.length)
                Expanded(
                  child: _SectionCard(section: _sections[row * 2 + 1]),
                ),
            ],
          ),
        ),
      );

  void _showSearch(BuildContext context) {
    showSearch(context: context, delegate: _ManualSearchDelegate());
  }
}

class _Section {
  final IconData icon;
  final String title;
  final String content;
  const _Section({
    required this.icon,
    required this.title,
    required this.content,
  });
}

class _SectionCard extends StatelessWidget {
  final _Section section;
  const _SectionCard({required this.section});

  @override
  Widget build(BuildContext context) {
    final color = _colorForIndex(section.title.hashCode);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(section.icon, color: color, size: 22),
        ),
        title: Text(
          section.title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          Text(
            section.content,
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  static Color _colorForIndex(int hash) {
    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.tertiary,
      AppColors.success,
      AppColors.warning,
      AppColors.info,
      AppColors.error,
      AppColors.textSecondary,
    ];
    return colors[hash.abs() % colors.length];
  }
}

class _ManualSearchDelegate extends SearchDelegate<String?> {
  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () => query = '',
        ),
      ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => close(context, null),
      );

  @override
  Widget buildResults(BuildContext context) => _buildSearchList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearchList(context);

  Widget _buildSearchList(BuildContext context) {
    final results = ManualScreen._sections.where((s) =>
        s.title.toLowerCase().contains(query.toLowerCase()) ||
        s.content.toLowerCase().contains(query.toLowerCase()));
    if (query.isEmpty) {
      return const Center(
        child: Text('Escriba un termino para buscar en el manual'),
      );
    }
    if (results.isEmpty) {
      return const Center(child: Text('No se encontraron resultados'));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: results.map((s) => Card(
        margin: const EdgeInsets.only(bottom: 8),
        child: ExpansionTile(
          leading: Icon(s.icon, color: AppColors.primary),
          title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(s.content, style: TextStyle(fontSize: 13, height: 1.5, color: AppColors.textSecondary)),
          ],
        ),
      )).toList(),
    );
  }
}
