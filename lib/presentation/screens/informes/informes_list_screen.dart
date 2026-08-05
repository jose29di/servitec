import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/permission_utils.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/informes_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/clientes_repository.dart';
import '../../../data/repositories/sucursales_repository.dart';
import '../../../data/repositories/empresa_config_repository.dart';
import '../../../services/pdf_generator_service.dart';
import '../../../injection/dependency_injection.dart';
import 'informe_form_screen.dart';

class InformesListScreen extends ConsumerStatefulWidget {
  const InformesListScreen({super.key});

  @override
  ConsumerState<InformesListScreen> createState() => _InformesListScreenState();
}

class _InformesListScreenState extends ConsumerState<InformesListScreen> {
  String _filtroTipo = 'Todos';
  bool _isGeneratingPdf = false;

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(currentUserProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Informes Tecnicos')),
      body: Column(
        children: [
          _buildFiltros(),
          if (_isGeneratingPdf)
            const LinearProgressIndicator(),
          Expanded(
            child: userAsync.when(
              data: (user) {
                if (user == null) return const Center(child: Text('No hay usuario'));
                final informesAsync =
                    ref.watch(informesByTecnicoProvider(user.idGlobal ?? user.id.toString()));
                return informesAsync.when(
                  data: (informes) {
                    final filtrados = _filtroTipo == 'Todos'
                        ? informes
                        : informes.where((i) => i.informe.tipoInforme == _filtroTipo).toList();
                    return filtrados.isEmpty
                        ? _buildEmptyState()
                        : _buildList(filtrados);
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('Error: $e')),
                );
              },
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final user = await ref.read(authRepositoryProvider).getCurrentUser();
          if (user != null && context.mounted) {
            final key = user.idGlobal ?? user.id.toString();
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InformeFormScreen(
                    tecnicoIdGlobal: key),
              ),
            );
            if (mounted) {
              ref.invalidate(informesByTecnicoProvider(key));
            }
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFiltros() => Padding(
        padding: const EdgeInsets.all(16),
        child: SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'Todos', label: Text('Todos')),
            ButtonSegment(value: 'Residencial', label: Text('Res.')),
            ButtonSegment(value: 'Comercial', label: Text('Com.')),
            ButtonSegment(value: 'Industrial', label: Text('Ind.')),
          ],
          selected: {_filtroTipo},
          onSelectionChanged: (sel) => setState(() => _filtroTipo = sel.first),
        ),
      );

  Widget _buildEmptyState() => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.description_outlined,
                size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay informes',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para crear un informe'),
          ],
        ),
      );

  Widget _buildList(List<({InformeEntity informe, String? nombreCliente, String? direccionSucursal})> informes) =>
      ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: informes.length,
        itemBuilder: (_, i) => _buildInformeCard(informes[i]),
      );

  Widget _buildInformeCard(({InformeEntity informe, String? nombreCliente, String? direccionSucursal}) item) {
    final informe = item.informe;
    final nombreCliente = item.nombreCliente;
    final direccionSucursal = item.direccionSucursal;

    return Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () => _openEdit(informe),
                      borderRadius: BorderRadius.circular(6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _tipoColor(informe.tipoInforme)
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  informe.tipoInforme,
                                  style: TextStyle(
                                      color: _tipoColor(informe.tipoInforme),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                              const Spacer(),
                              if (informe.version > 1)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: AppColors.versionBannerBg,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text('v${informe.version}',
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 10)),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(informe.codigoInforme,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontFamily: 'monospace')),
                          const SizedBox(height: 4),
                          Text(
                              'Visita: ${FormatUtils.formatDate(informe.fechaVisita)}',
                              style: Theme.of(context).textTheme.bodySmall),
                          if (informe.atendidoPor != null && informe.atendidoPor!.isNotEmpty)
                            Text(
                                'Atendio: ${informe.atendidoPor}',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.secondary)),
                          if (nombreCliente != null)
                            Text(
                                'Cliente: $nombreCliente',
                                style: Theme.of(context).textTheme.bodySmall),
                          if (direccionSucursal != null)
                            Text(
                                'Ubicacion: $direccionSucursal',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textHint)),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: _plantillaColor(informe.tipoPlantilla).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(
                                color: _plantillaColor(informe.tipoPlantilla).withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              informe.tipoPlantilla,
                              style: TextStyle(
                                color: _plantillaColor(informe.tipoPlantilla),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _openEdit(informe),
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text('Editar'),
                    ),
                    const SizedBox(width: 4),
                    TextButton.icon(
                      onPressed: () => _generarPDF(informe),
                      icon: const Icon(Icons.picture_as_pdf, size: 18),
                      label: const Text('PDF'),
                    ),
                    const SizedBox(width: 4),
                    TextButton.icon(
                      onPressed: () => _compartirPDF(informe),
                      icon: const Icon(Icons.share, size: 18),
                      label: const Text('Compartir'),
                    ),
                    const SizedBox(width: 4),
                    PopupMenuButton<String>(
                      icon: const Icon(Icons.more_vert),
                      tooltip: 'Mas opciones',
                      onSelected: (value) {
                        if (value == 'delete') _confirmDelete(informe);
                      },
                      itemBuilder: (_) => const [
                        PopupMenuItem(
                          value: 'delete',
                          child: ListTile(
                            leading: Icon(Icons.delete_outline, color: AppColors.error),
                            title: Text('Eliminar', style: TextStyle(color: AppColors.error)),
                            contentPadding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );

  }

  Future<void> _confirmDelete(InformeEntity informe) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar informe'),
        content: Text('Desea eliminar el informe "${informe.codigoInforme}"?\n\nEsta accion no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error, foregroundColor: Colors.white),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      await ref.read(informesRepositoryProvider).delete(informe.id!);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Informe eliminado'), backgroundColor: AppColors.success),
        );
        final user = await ref.read(authRepositoryProvider).getCurrentUser();
        if (user != null && mounted) {
          ref.invalidate(informesByTecnicoProvider(user.idGlobal ?? user.id.toString()));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al eliminar: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _openEdit(InformeEntity informe) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => InformeFormScreen(informe: informe)),
    );
    if (mounted) {
      final user = await ref.read(authRepositoryProvider).getCurrentUser();
      if (user != null) {
        ref.invalidate(informesByTecnicoProvider(user.idGlobal ?? user.id.toString()));
      }
    }
  }

  Future<void> _generarPDF(InformeEntity informe) async {
    if (informe.id == null) return;
    setState(() => _isGeneratingPdf = true);
    try {
      final repo = ref.read(informesRepositoryProvider);
      final clientesRepo = ref.read(clientesRepositoryProvider);
      final sucursalesRepo = ref.read(sucursalesRepositoryProvider);
      final authRepo = ref.read(authRepositoryProvider);

      final cliente = await clientesRepo.getById(informe.clienteId);
      final sucursales = await sucursalesRepo.getByCliente(informe.clienteId);
      final sucursal = sucursales.where((s) => s.id == informe.sucursalId).firstOrNull;
      if (cliente == null || sucursal == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error: Cliente o sucursal no encontrados'), backgroundColor: AppColors.error),
          );
        }
        return;
      }

      final currentUser = await authRepo.getCurrentUser();
      final tecnico = currentUser ?? UsuarioEntity(
        idGlobal: informe.tecnicoIdGlobal,
        username: informe.tecnicoIdGlobal,
        nombre: informe.tecnicoIdGlobal,
        rol: 'TECNICO',
        passwordHash: '',
      );

      final actividades = await repo.getActividadesByInforme(informe.id!);
      final respuestas = await repo.getRespuestasByInforme(informe.id!);

      final bancoActivities = await repo.getBancoActividades();
      final actMap = <int, String>{for (final a in bancoActivities) a.id: a.descripcionActividad};

      final bancoPreguntas = await repo.getPreguntasByTipo(informe.tipoInforme);
      final pregMap = <int, String>{for (final p in bancoPreguntas) p.id: p.descripcionPregunta};

      final bancoInspeccion = await repo.getBancoInspeccionSfv();
      final inspeccionEtiquetaMap = <String, String>{for (final b in bancoInspeccion) b.clave: b.etiqueta};

      final pdfActividades = actividades.map((a) => PdfActividad(
        actividad: actMap[a.actividadId] ?? 'Actividad #${a.actividadId}',
        observacion: a.observacion,
      )).toList();

      final pdfRespuestas = respuestas.map((r) => PdfRespuesta(
        pregunta: pregMap[r.preguntaId] ?? 'Pregunta #${r.preguntaId}',
        respuesta: r.respuestaTexto ?? r.respuestaNumerica?.toString() ?? r.respuestaSeleccion ?? '',
        isCumple: r.isCumple,
        observacion: r.observacion,
      )).toList();

      final datosMap = <String, dynamic>{};
      try {
        final json = informe.datosEspecificosJson;
        if (json.isNotEmpty && json != '{}') datosMap.addAll(jsonDecode(json) as Map<String, dynamic>);
      } catch (_) {}

      final descGeneral = datosMap['descripcion_general']?.toString() ?? '';
      final hallazgoDesc = datosMap['hallazgo_descripcion']?.toString() ?? '';

      final hallazgosData = datosMap['actividad_hallazgos'] as Map<String, dynamic>?;
      final pdfHallazgos = <PdfHallazgo>[];
      for (final a in actividades) {
        final hData = hallazgosData?[a.actividadId.toString()] as Map<String, dynamic>?;
        final descLarga = hData?['descripcion_larga']?.toString() ?? '';
        final fotos = hData?['fotos'] != null ? List<String>.from(hData!['fotos'] as List) : <String>[];
        pdfHallazgos.add(PdfHallazgo(
          actividad: actMap[a.actividadId] ?? 'Actividad #${a.actividadId}',
          observacion: a.observacion,
          descripcionLarga: descLarga,
          fotos: fotos,
        ));
      }

      final conclusionesList = (datosMap['conclusiones'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .where((t) => t.isNotEmpty)
          .toList() ?? [];

      final empresa = await ref.read(empresaConfigRepositoryProvider).getConfig();

      final firmaTecnico = datosMap['firma_tecnico_path'] as String?;
      final firmaCliente = datosMap['firma_cliente_path'] as String?;
      final porcFotos = datosMap['porcentaje_fotos'] is int ? datosMap['porcentaje_fotos'] as int : 100;
      final filePath = await PdfGeneratorService.generateInformePdf(
        informe: informe,
        cliente: cliente,
        sucursal: sucursal,
        tecnico: tecnico,
        empresa: empresa,
        actividades: pdfActividades,
        respuestas: pdfRespuestas,
        descripcionGeneral: descGeneral,
        hallazgoDescripcion: hallazgoDesc,
        hallazgos: pdfHallazgos,
        conclusiones: conclusionesList,
        firmaTecnicoPath: firmaTecnico,
        firmaClientePath: firmaCliente,
        clienteEmail: cliente.emailContacto,
        porcentajeFotos: porcFotos,
        sfvCargas: _buildSfvCargasPdf(datosMap),
        sfvEvidencias: _buildSfvEvidenciasPdf(datosMap),
        sfvAdecuaciones: _buildSfvListPdf(datosMap, 'adecuaciones'),
        sfvRecomendaciones: _buildSfvListPdf(datosMap, 'recomendaciones'),
        sfvFactibilidad: datosMap['factibilidad']?.toString() ?? '',
        sfvInspeccionCampos: _buildSfvInspeccionCamposPdf(datosMap, inspeccionEtiquetaMap),
        datosEspecificos: _extractDatosEspecificos(datosMap, informe),
      );

      if (mounted) {
        _showPdfActions(context, filePath, cliente.emailContacto);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al generar PDF: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isGeneratingPdf = false);
    }
  }

  Future<void> _compartirPDF(InformeEntity informe) async {
    try {
      final repo = ref.read(informesRepositoryProvider);
      if (informe.id == null) return;
      final actividades = await repo.getActividadesByInforme(informe.id!);
      final respuestas = await repo.getRespuestasByInforme(informe.id!);

      final bancoActivities = await repo.getBancoActividades();
      final actMap = <int, String>{for (final a in bancoActivities) a.id: a.descripcionActividad};

      final bancoPreguntas = await repo.getPreguntasByTipo(informe.tipoInforme);
      final pregMap = <int, String>{for (final p in bancoPreguntas) p.id: p.descripcionPregunta};

      final bancoInspeccion = await repo.getBancoInspeccionSfv();
      final inspeccionEtiquetaMap = <String, String>{for (final b in bancoInspeccion) b.clave: b.etiqueta};

      final datosMap = <String, dynamic>{};
      try {
        final json = informe.datosEspecificosJson;
        if (json.isNotEmpty && json != '{}') datosMap.addAll(jsonDecode(json) as Map<String, dynamic>);
      } catch (_) {}

      final pdfActividades = actividades.map((a) => PdfActividad(
        actividad: actMap[a.actividadId] ?? 'Actividad #${a.actividadId}',
        observacion: a.observacion,
      )).toList();

      final pdfRespuestas = respuestas.map((r) => PdfRespuesta(
        pregunta: pregMap[r.preguntaId] ?? 'Pregunta #${r.preguntaId}',
        respuesta: r.respuestaTexto ?? r.respuestaNumerica?.toString() ?? r.respuestaSeleccion ?? '',
        isCumple: r.isCumple,
        observacion: r.observacion,
      )).toList();

      final conclusionesList = (datosMap['conclusiones'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .where((t) => t.isNotEmpty)
          .toList() ?? [];

      final clientesRepo = ref.read(clientesRepositoryProvider);
      final sucursalesRepo = ref.read(sucursalesRepositoryProvider);
      final authRepo = ref.read(authRepositoryProvider);
      final empresa = await ref.read(empresaConfigRepositoryProvider).getConfig();

      final cliente = await clientesRepo.getById(informe.clienteId);
      final sucursales = await sucursalesRepo.getByCliente(informe.clienteId);
      final sucursal = sucursales.where((s) => s.id == informe.sucursalId).firstOrNull;
      final currentUser = await authRepo.getCurrentUser();

      if (cliente == null || sucursal == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cliente o sucursal no encontrados'), backgroundColor: AppColors.error),
          );
        }
        return;
      }

      final tecnico = currentUser ?? UsuarioEntity(
        idGlobal: informe.tecnicoIdGlobal,
        username: informe.tecnicoIdGlobal,
        nombre: informe.tecnicoIdGlobal,
        rol: 'TECNICO',
        passwordHash: '',
      );

      final hallazgosData = datosMap['actividad_hallazgos'] as Map<String, dynamic>?;
      final pdfHallazgos = <PdfHallazgo>[];
      for (final a in actividades) {
        final hData = hallazgosData?[a.actividadId.toString()] as Map<String, dynamic>?;
        pdfHallazgos.add(PdfHallazgo(
          actividad: actMap[a.actividadId] ?? 'Actividad #${a.actividadId}',
          observacion: a.observacion,
          descripcionLarga: hData?['descripcion_larga']?.toString() ?? '',
          fotos: hData?['fotos'] != null ? List<String>.from(hData!['fotos'] as List) : <String>[],
        ));
      }

      final firmaTecnico = datosMap['firma_tecnico_path'] as String?;
      final firmaCliente = datosMap['firma_cliente_path'] as String?;
      final porcFotos = datosMap['porcentaje_fotos'] is int ? datosMap['porcentaje_fotos'] as int : 100;
      final filePath = await PdfGeneratorService.generateInformePdf(
        informe: informe,
        cliente: cliente,
        sucursal: sucursal,
        tecnico: tecnico,
        empresa: empresa,
        actividades: pdfActividades,
        respuestas: pdfRespuestas,
        descripcionGeneral: datosMap['descripcion_general']?.toString() ?? '',
        hallazgoDescripcion: datosMap['hallazgo_descripcion']?.toString() ?? '',
        hallazgos: pdfHallazgos,
        conclusiones: conclusionesList,
        firmaTecnicoPath: firmaTecnico,
        firmaClientePath: firmaCliente,
        clienteEmail: cliente.emailContacto,
        porcentajeFotos: porcFotos,
        sfvCargas: _buildSfvCargasPdf(datosMap),
        sfvEvidencias: _buildSfvEvidenciasPdf(datosMap),
        sfvAdecuaciones: _buildSfvListPdf(datosMap, 'adecuaciones'),
        sfvRecomendaciones: _buildSfvListPdf(datosMap, 'recomendaciones'),
        sfvFactibilidad: datosMap['factibilidad']?.toString() ?? '',
        sfvInspeccionCampos: _buildSfvInspeccionCamposPdf(datosMap, inspeccionEtiquetaMap),
        datosEspecificos: _extractDatosEspecificos(datosMap, informe),
      );

      if (mounted) {
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(filePath)],
            text: 'Informe Tecnico ${informe.codigoInforme}',
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al compartir: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  void _showPdfActions(BuildContext context, String filePath, [String? clienteEmail]) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text('Compartir PDF'),
              onTap: () {
                Navigator.pop(ctx);
                SharePlus.instance.share(
                  ShareParams(files: [XFile(filePath)], text: 'Informe Tecnico'),
                );
              },
            ),
            if (clienteEmail != null && clienteEmail.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text('Enviar por Email'),
                subtitle: Text(clienteEmail, style: const TextStyle(fontSize: 12)),
                onTap: () {
                  Navigator.pop(ctx);
                  _sendPdfEmail(filePath, clienteEmail);
                },
              ),
            ListTile(
              leading: const Icon(Icons.save_alt),
              title: const Text('Guardar en dispositivo'),
              onTap: () {
                Navigator.pop(ctx);
                _savePdfToDownloads(filePath);
              },
            ),
            ListTile(
              leading: const Icon(Icons.open_in_new),
              title: const Text('Abrir PDF'),
              onTap: () {
                Navigator.pop(ctx);
                _openPdf(filePath);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _sendPdfEmail(String filePath, String clienteEmail) async {
    try {
      final emailService = ref.read(emailServiceProvider);
      await emailService.sendViaShare(filePath, clienteEmail);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Abriendo cliente de correo...'), backgroundColor: AppColors.info),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _savePdfToDownloads(String filePath) async {
    try {
      final granted = await requestDownloadPermission(context);
      if (!granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Permiso denegado. Use "Compartir" para guardar el PDF'),
              backgroundColor: AppColors.warning,
            ),
          );
        }
        return;
      }

      final dir = Directory('/storage/emulated/0/Download');
      if (await dir.exists()) {
        final file = File(filePath);
        final destPath = '${dir.path}/${file.uri.pathSegments.last}';
        await file.copy(destPath);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('PDF guardado en Descargas'), backgroundColor: AppColors.success),
          );
        }
        return;
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Carpeta de Descargas no disponible'), backgroundColor: AppColors.warning),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  void _openPdf(String filePath) {
    final file = File(filePath);
    if (file.existsSync()) {
      _showPdfActions(context, filePath);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Archivo PDF no encontrado'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Color _tipoColor(String tipo) => switch (tipo) {
        'Residencial' => AppColors.success,
        'Comercial' => AppColors.info,
        'Industrial' => AppColors.warning,
        _ => AppColors.primary,
      };

  Color _plantillaColor(String plantilla) => switch (plantilla) {
        'Levantamiento' => AppColors.tertiary,
        'InspeccionSFV' => AppColors.warning,
        _ => AppColors.textSecondary,
      };

  List<PdfSfvCarga> _buildSfvCargasPdf(Map<String, dynamic> datosMap) {
    final list = datosMap['cargas_respaldar'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((c) {
      final m = c as Map<String, dynamic>;
      return PdfSfvCarga(
        equipo: m['equipo']?.toString() ?? '',
        pico: m['pico']?.toString() ?? '',
        nominal: m['nominal']?.toString() ?? '',
        fotoPath: m['foto']?.toString(),
      );
    }).toList();
  }

  List<PdfSfvEvidencia> _buildSfvEvidenciasPdf(Map<String, dynamic> datosMap) {
    final list = datosMap['evidencias_fotograficas'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) {
      final m = e as Map<String, dynamic>;
      return PdfSfvEvidencia(
        titulo: m['titulo']?.toString() ?? '',
        descripcion: m['descripcion']?.toString() ?? '',
        fotos: m['fotos'] != null ? List<String>.from(m['fotos'] as List) : const [],
      );
    }).toList();
  }

  List<PdfSfvInspeccionCampo> _buildSfvInspeccionCamposPdf(Map<String, dynamic> datosMap, Map<String, String> etiquetaMap) {
    final data = datosMap['inspeccion_tecnica'];
    if (data == null) return [];

    if (data is List) {
      return data.map((item) {
        final m = item as Map<String, dynamic>;
        return PdfSfvInspeccionCampo(
          etiqueta: m['etiqueta']?.toString() ?? 'Campo',
          valor: m['valor']?.toString() ?? '',
        );
      }).where((c) => c.valor.isNotEmpty).toList();
    }

    if (data is Map) {
      final inspeccion = data as Map<String, dynamic>;
      if (inspeccion.isEmpty) return [];
      return inspeccion.entries
          .where((e) => e.value.toString().trim().isNotEmpty)
          .map((e) => PdfSfvInspeccionCampo(
            etiqueta: etiquetaMap[e.key] ?? e.key,
            valor: e.value.toString(),
          ))
          .toList();
    }

    return [];
  }

  List<String> _buildSfvListPdf(Map<String, dynamic> datosMap, String key) {
    final list = datosMap[key] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => e.toString()).where((t) => t.isNotEmpty).toList();
  }
  static const _systemKeys = {
    'descripcion_general', 'hallazgo_descripcion', 'actividad_hallazgos',
    'conclusiones', 'firma_tecnico_path', 'firma_cliente_path', 'porcentaje_fotos',
    'sistema_propuesto', 'inspeccion_tecnica', 'cargas_aplica', 'cargas_respaldar',
    'evidencias_fotograficas', 'factibilidad', 'adecuaciones', 'recomendaciones',
  };

  static const _labelMap = {
    'medidor_cantidad': 'Cantidad de Medidores',
    'medidor_tipo': 'Tipo de Medidor',
    'medidor_marca': 'Marca',
    'medidor_calibre': 'Calibre (A)',
    'acometida_tipo': 'Tipo de Acometida',
    'acometida_material': 'Material',
    'acometida_estado': 'Estado',
    'acometida_calibre': 'Calibre',
    'carga_contratada': 'Carga Contratada (kW)',
    'carga_total': 'Carga Total Instalada (kW)',
    'carga_critica_descripcion': 'Descripcion Cargas Criticas',
    'carga_critica_kw': 'Potencia Cargas Criticas (kW)',
    'transformador_cantidad': 'Cantidad de Transformadores',
    'transformador_kva': 'Capacidad (kVA)',
    'transformador_kva_total': 'Capacidad Total (kVA)',
    'tablero_cantidad': 'Cantidad de Tableros',
    'tablero_tipo': 'Tipo de Tablero',
    'factor_potencia': 'Factor de Potencia',
    'demanda_maxima': 'Demanda Maxima (kW)',
    'diagrama_unifilar': 'Diagrama Unifilar (ruta)',
    'protecciones_tipo': 'Tipo de Protecciones',
  };

  List<MapEntry<String, String>> _extractDatosEspecificos(Map<String, dynamic> datosMap, [InformeEntity? informe]) {
    final result = <MapEntry<String, String>>[];
    for (final entry in datosMap.entries) {
      if (_systemKeys.contains(entry.key)) continue;
      final val = entry.value?.toString().trim() ?? '';
      if (val.isNotEmpty) {
        result.add(MapEntry(_labelMap[entry.key] ?? entry.key, val));
      }
    }
    return result;
  }
}

final informesByTecnicoProvider =
    FutureProvider.family<List<({InformeEntity informe, String? nombreCliente, String? direccionSucursal})>, String>((ref, tecnicoId) async {
  final repo = ref.watch(informesRepositoryProvider);
  final informes = await repo.getByTecnico(tecnicoId);
  if (informes.isEmpty) return [];

  final clientesRepo = ref.watch(clientesRepositoryProvider);
  final sucursalesRepo = ref.watch(sucursalesRepositoryProvider);

  final clienteIds = informes.map((i) => i.clienteId).toSet().toList();
  final sucursalIds = informes.map((i) => i.sucursalId).toSet().toList();

  final clientes = <int, ClienteEntity>{};
  final sucursales = <int, SucursalEntity>{};

  for (final id in clienteIds) {
    final c = await clientesRepo.getById(id);
    if (c != null) clientes[id] = c;
  }
  for (final id in sucursalIds) {
    final s = await sucursalesRepo.getById(id);
    if (s != null) sucursales[id] = s;
  }

  return informes.map((i) => (
    informe: i,
    nombreCliente: clientes[i.clienteId]?.nombreCliente,
    direccionSucursal: sucursales[i.sucursalId]?.direccion,
  )).toList();
});

final currentUserProvider = FutureProvider<UsuarioEntity?>((ref) async {
  final repo = ref.watch(authRepositoryProvider);
  return repo.getCurrentUser();
});
