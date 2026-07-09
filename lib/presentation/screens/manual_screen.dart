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
4. Sincronice los datos iniciales (clientes, actividades, preguntas, empresa).
5. Registre un usuario tecnico desde la pantalla de inicio de sesion.
6. Complete los datos del tecnico (Menu > Datos del Tecnico) incluyendo firma digital.
7. Configure los datos de la empresa (Menu > Datos de Empresa).''',
    ),
    _Section(
      icon: Icons.description,
      title: 'Informes Tecnicos',
      content: '''
- Para crear un informe presione el boton flotante "+" o Menu > Informes Tecnicos.
- Seleccione la plantilla: "Levantamiento" (original) o "InspeccionSFV" (sistema fotovoltaico).
- Seleccione un cliente existente (el tipo de informe se define automaticamente del cliente).
- Complete los datos generales: fecha de visita, motivo, atendido por.
- Seleccione actividades a inspeccionar desde el banco de actividades.
- Agregue preguntas individualmente mediante el buscador (no se cargan todas automaticamente).
- Complete hallazgos con descripcion larga y fotos para cada actividad.
- Agregue conclusiones una por una.
- En la plantilla SFV complete adicionalmente: sistema propuesto, inspeccion tecnica, cargas a respaldar, evidencias fotograficas y conclusion tecnica.
- Capture fotos desde camara o galeria.
- Agregue la firma del cliente en el visor de firmas.
- Guarde como borrador o finalice el informe.
- Genere el PDF desde la lista de informes (icono PDF o Compartir).
- Los informes se sincronizan automaticamente con Turso cuando haya conexion.''',
    ),
    _Section(
      icon: Icons.people,
      title: 'Clientes',
      content: '''
- Gestion de clientes con RUC (13 digitos, modulo 10, termina en 001), Cedula (10 digitos, modulo 10) o Pasaporte (2-3 letras + 6-9 digitos).
- Cada cliente puede tener multiples sucursales/ubicaciones.
- El tipo de cliente (Residencial, Comercial, Industrial) determina el tipo de informe.
- Busqueda por nombre, RUC o cedula.
- Los datos del cliente se sincronizan bidireccionalmente con Turso.''',
    ),
    _Section(
      icon: Icons.storage,
      title: 'Bancos',
      content: '''
Los bancos almacenan datos maestros configurables por el usuario:
- Actividades: lista de actividades de inspeccion (31 pre-cargadas).
- Preguntas: preguntas con respuestas para cada tipo de informe (17 pre-cargadas).
- Evidencias SFV: plantillas de evidencias fotograficas para informes SFV.
- Cargas SFV: equipos/cargas electricas predefinidas con valores pico y nominal.
- Inspeccion SFV: campos de inspeccion tecnica (etiqueta, clave, tipo de input).
- Cada banco tiene proteccion de borrado: no se puede eliminar un item si esta siendo usado en algun informe.''',
    ),
    _Section(
      icon: Icons.picture_as_pdf,
      title: 'Generacion de PDF',
      content: '''
- El PDF se genera en formato A4 con dos layouts diferentes segun la plantilla:
  * LEVANTAMIENTO: 4 secciones (Encabezado, Actividades, Hallazgos, Conclusiones).
  * INSPECCION SFV: 6 secciones (Datos Generales, Sistema Propuesto, Inspeccion Tecnica, Cargas, Evidencias, Conclusion Tecnica).
- Solo se muestran en el PDF las secciones y campos que el tecnico completo.
- Las fotos se incrustan en el PDF con tamanio configurable (control deslizante).
- Las firmas del tecnico y cliente se incluyen como imagenes.
- Despues de generar puede: compartir, enviar por email, guardar en dispositivo o abrir.
- Los PDFs se almacenan en la carpeta de documentos de la aplicacion.''',
    ),
    _Section(
      icon: Icons.sync,
      title: 'Sincronizacion',
      content: '''
- La aplicacion funciona 100% offline: todos los datos se almacenan localmente en SQLite.
- La sincronizacion con Turso es manual (boton de sync en la barra superior).
- Reglas de sincronizacion:
  * Datos maestros (usuarios, clientes, actividades, preguntas, empresa): sincronizacion BIDIRECCIONAL.
  * Informes propios: solo SUBIDA (nunca descarga informes de otros dispositivos).
  * Informes del equipo: solo descarga (solo texto, sin imagenes).
- El badge en el icono de sync muestra cuantos cambios locales estan pendientes de subir.
- Al crear o modificar datos sin conexion, quedan marcados para sincronizar cuando haya conexion.''',
    ),
    _Section(
      icon: Icons.account_circle,
      title: 'Perfil del Tecnico',
      content: '''
- Configure sus datos profesionales: titulo, cedula, telefono, email.
- Capture su firma digital (usada automaticamente en los PDFs generados).
- El nombre del tecnico aparece en todos los informes que cree.
- Los datos se guardan localmente y se sincronizan con Turso.''',
    ),
    _Section(
      icon: Icons.business,
      title: 'Datos de Empresa',
      content: '''
- Configure la informacion corporativa que aparece en los PDFs: razon social, RUC, direccion, telefono, email, sitio web.
- Estos datos se sincronizan con Turso y son compartidos con el equipo.
- Si no hay configuracion de empresa, el PDF muestra "ServiTec" como nombre por defecto.''',
    ),
    _Section(
      icon: Icons.info_outline,
      title: 'Acerca de',
      content: '''
- Muestra la version de la aplicacion, descripcion y datos del desarrollador.
- Incluye enlaces de contacto (tap para abrir email, telefono, web).
- Informacion de licencia de uso.''',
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
