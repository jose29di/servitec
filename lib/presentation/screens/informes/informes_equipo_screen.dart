import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/empresa_config_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/informes_repository.dart';
import '../../../injection/dependency_injection.dart';
import '../../../services/pdf_generator_service.dart';

class InformesEquipoScreen extends ConsumerStatefulWidget {
  const InformesEquipoScreen({super.key});

  @override
  ConsumerState<InformesEquipoScreen> createState() => _InformesEquipoScreenState();
}

class _InformesEquipoScreenState extends ConsumerState<InformesEquipoScreen> {
  @override
  Widget build(BuildContext context) {
    final reportsAsync = ref.watch(informesEquipoProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Informes del Equipo')),
      body: reportsAsync.when(
        data: (reports) => reports.isEmpty
            ? _buildEmptyState()
            : _buildList(reports),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  Widget _buildEmptyState() => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.group_work_outlined,
                size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay informes del equipo',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Sincronice para descargar informes\nde otros tecnicos',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary)),
          ],
        ),
      );

  Widget _buildList(List<_EquipoReport> reports) => ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: reports.length,
        itemBuilder: (_, i) => _buildCard(reports[i]),
      );

  Widget _buildCard(_EquipoReport r) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _tipoColor(r.tipoInforme).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(r.tipoInforme,
                        style: TextStyle(
                            color: _tipoColor(r.tipoInforme),
                            fontSize: 11,
                            fontWeight: FontWeight.w600)),
                  ),
                  const SizedBox(width: 8),
                  Text(r.codigoInforme,
                      style: const TextStyle(fontSize: 12, fontFamily: 'monospace')),
                  const Spacer(),
                  if (!r.isLeido)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.info,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              _infoRow('Tecnico', r.tecnicoNombre),
              _infoRow('Cliente', r.clienteNombre),
              _infoRow('RUC', r.clienteRuc),
              _infoRow('Direccion', r.sucursalDireccion),
              _infoRow('Visita', _fmtDate(r.fechaVisita)),
              const Divider(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _verDetalle(r),
                    icon: const Icon(Icons.visibility, size: 18),
                    label: const Text('Detalle'),
                  ),
                  const SizedBox(width: 4),
                  TextButton.icon(
                    onPressed: () => _generarPDF(r),
                    icon: const Icon(Icons.picture_as_pdf, size: 18),
                    label: const Text('PDF'),
                  ),
                  const SizedBox(width: 4),
                  TextButton.icon(
                    onPressed: () => _compartir(r),
                    icon: const Icon(Icons.share, size: 18),
                    label: const Text('Compartir'),
                  ),
                ],
              ),
            ],
          ),
        ),
      );

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 2),
        child: Row(
          children: [
            SizedBox(
              width: 70,
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
            ),
            Expanded(
              child: Text(value, style: const TextStyle(fontSize: 12)),
            ),
          ],
        ),
      );

  String _fmtDate(String iso) {
    try {
      return FormatUtils.formatDate(DateTime.parse(iso));
    } catch (_) {
      return iso;
    }
  }

  void _verDetalle(_EquipoReport r) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(r.codigoInforme),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _detalleRow('Tecnico', r.tecnicoNombre),
              _detalleRow('Cliente', r.clienteNombre),
              _detalleRow('RUC', r.clienteRuc),
              _detalleRow('Direccion', r.sucursalDireccion),
              _detalleRow('Tipo', r.tipoInforme),
              _detalleRow('Visita', _fmtDate(r.fechaVisita)),
              _detalleRow('Informe', _fmtDate(r.fechaInforme)),
              if (r.datosEspecificosJson.isNotEmpty && r.datosEspecificosJson != '{}') ...[
                const SizedBox(height: 8),
                const Text('Datos Especificos:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 4),
                Text(r.datosEspecificosJson,
                    style: const TextStyle(fontSize: 11, fontFamily: 'monospace')),
              ],
              if (r.actividadesJson.isNotEmpty && r.actividadesJson != '[]') ...[
                const SizedBox(height: 8),
                const Text('Actividades:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                const SizedBox(height: 4),
                ..._parseActividadesJson(r.actividadesJson).map((a) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('• ', style: TextStyle(fontSize: 11)),
                          Expanded(
                            child: Text(a, style: const TextStyle(fontSize: 11)),
                          ),
                        ],
                      ),
                    )),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cerrar')),
        ],
      ),
    );
    ref.read(informesEquipoDaoProvider).markAsRead(r.idGlobalInforme);
  }

  Widget _detalleRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 80,
              child: Text(label,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 12, color: AppColors.textSecondary)),
            ),
            Expanded(child: Text(value, style: const TextStyle(fontSize: 12))),
          ],
        ),
      );

  List<String> _parseActividadesJson(String jsonStr) {
    try {
      final list = jsonDecode(jsonStr) as List;
      return list.map((e) => e.toString()).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _generarPDF(_EquipoReport r) async {
    try {
      final empresa = await ref.read(empresaConfigRepositoryProvider).getConfig();
      final authRepo = ref.read(authRepositoryProvider);
      final repo = ref.read(informesRepositoryProvider);
      final currentUser = await authRepo.getCurrentUser();
      final tecnico = currentUser ?? UsuarioEntity(
        idGlobal: '',
        username: 'tecnico',
        nombre: 'Tecnico',
        rol: 'TECNICO',
        passwordHash: '',
      );

      Map<String, dynamic> parseDatos() {
        try {
          if (r.datosEspecificosJson.isEmpty || r.datosEspecificosJson == '{}') return {};
          return jsonDecode(r.datosEspecificosJson) as Map<String, dynamic>;
        } catch (_) {
          return {};
        }
      }

      List<PdfActividad> parseActividadesList() {
        try {
          if (r.actividadesJson.isEmpty || r.actividadesJson == '[]') return [];
          final list = jsonDecode(r.actividadesJson) as List;
          return list.map((e) {
            if (e is Map) {
              return PdfActividad(
                actividad: e['actividad']?.toString() ?? '',
                observacion: e['observacion']?.toString() ?? '',
              );
            }
            return PdfActividad(actividad: e.toString(), observacion: '');
          }).toList();
        } catch (_) {
          return [];
        }
      }

      final datosMap = parseDatos();
      final bancoInspeccion = await repo.getBancoInspeccionSfv();
      final inspeccionEtiquetaMap = <String, String>{for (final b in bancoInspeccion) b.clave: b.etiqueta};

      final informe = InformeEntity(
        codigoInforme: r.codigoInforme,
        tecnicoIdGlobal: r.tecnicoIdGlobal,
        clienteId: 0,
        sucursalId: 0,
        fechaVisita: DateTime.tryParse(r.fechaVisita) ?? DateTime.now(),
        fechaInforme: DateTime.tryParse(r.fechaInforme) ?? DateTime.now(),
        tipoInforme: r.tipoInforme,
        datosEspecificosJson: r.datosEspecificosJson,
      );

      final cliente = ClienteEntity(
        nombreCliente: r.clienteNombre,
        tipoDocumento: 'RUC',
        numeroDocumento: r.clienteRuc,
        identificacionRuc: r.clienteRuc,
        tipoCliente: r.tipoInforme,
      );

      final sucursal = SucursalEntity(
        clienteId: 0,
        direccion: r.sucursalDireccion,
      );

      final conclusionesList = (datosMap['conclusiones'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .where((t) => t.isNotEmpty)
          .toList() ?? [];

      final firmaTecnico = datosMap['firma_tecnico_path'] as String?;
      final firmaCliente = datosMap['firma_cliente_path'] as String?;
      final porcFotos = datosMap['porcentaje_fotos'] is int ? datosMap['porcentaje_fotos'] as int : 100;

      final filePath = await PdfGeneratorService.generateInformePdf(
        informe: informe,
        cliente: cliente,
        sucursal: sucursal,
        tecnico: tecnico,
        empresa: empresa,
        actividades: parseActividadesList(),
        respuestas: const [],
        descripcionGeneral: datosMap['descripcion_general']?.toString() ?? '',
        hallazgoDescripcion: datosMap['hallazgo_descripcion']?.toString() ?? '',
        hallazgos: const [],
        conclusiones: conclusionesList,
        firmaTecnicoPath: firmaTecnico,
        firmaClientePath: firmaCliente,
        porcentajeFotos: porcFotos,
        sfvCargas: _buildSfvCargasPdf(datosMap),
        sfvEvidencias: _buildSfvEvidenciasPdf(datosMap),
        sfvAdecuaciones: _buildSfvListPdf(datosMap, 'adecuaciones'),
        sfvRecomendaciones: _buildSfvListPdf(datosMap, 'recomendaciones'),
        sfvFactibilidad: datosMap['factibilidad']?.toString() ?? '',
        sfvInspeccionCampos: _buildSfvInspeccionCamposPdf(datosMap, inspeccionEtiquetaMap),
        datosEspecificos: _extractDatosEspecificos(datosMap),
      );

      if (mounted) {
        _showPdfActions(context, filePath);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al generar PDF: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  void _showPdfActions(BuildContext context, String filePath) {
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
            ListTile(
              leading: const Icon(Icons.save_alt),
              title: const Text('Guardar en dispositivo'),
              onTap: () {
                Navigator.pop(ctx);
                _savePdfToDownloads(filePath);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _savePdfToDownloads(String filePath) async {
    try {
      final dir = Directory('/storage/emulated/0/Download');
      if (await dir.exists()) {
        final file = File(filePath);
        final destPath = '${dir.path}/${file.uri.pathSegments.last}';
        await file.copy(destPath);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('PDF guardado en Descargas'), backgroundColor: AppColors.success),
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
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _compartir(_EquipoReport r) async {
    try {
      await _generarPDF(r);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al compartir: $e'), backgroundColor: AppColors.error),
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

  List<MapEntry<String, String>> _extractDatosEspecificos(Map<String, dynamic> datosMap) {
    const systemKeys = {
      'descripcion_general', 'hallazgo_descripcion', 'actividad_hallazgos',
      'conclusiones', 'firma_tecnico_path', 'firma_cliente_path', 'porcentaje_fotos',
      'sistema_propuesto', 'inspeccion_tecnica', 'cargas_aplica', 'cargas_respaldar',
      'evidencias_fotograficas', 'factibilidad', 'adecuaciones', 'recomendaciones',
    };
    const labelMap = {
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
    final result = <MapEntry<String, String>>[];
    for (final entry in datosMap.entries) {
      if (systemKeys.contains(entry.key)) continue;
      final val = entry.value?.toString().trim() ?? '';
      if (val.isNotEmpty) result.add(MapEntry(labelMap[entry.key] ?? entry.key, val));
    }
    return result;
  }
}

class _EquipoReport {
  final String idGlobalInforme;
  final String codigoInforme;
  final String tecnicoIdGlobal;
  final String tecnicoNombre;
  final String clienteNombre;
  final String clienteRuc;
  final String sucursalDireccion;
  final String fechaVisita;
  final String fechaInforme;
  final String tipoInforme;
  final String datosEspecificosJson;
  final String actividadesJson;
  final bool isLeido;

  _EquipoReport({
    required this.idGlobalInforme,
    required this.codigoInforme,
    required this.tecnicoIdGlobal,
    required this.tecnicoNombre,
    required this.clienteNombre,
    required this.clienteRuc,
    required this.sucursalDireccion,
    required this.fechaVisita,
    required this.fechaInforme,
    required this.tipoInforme,
    this.datosEspecificosJson = '{}',
    this.actividadesJson = '[]',
    this.isLeido = false,
  });
}

final informesEquipoProvider = FutureProvider<List<_EquipoReport>>((ref) async {
  final db = ref.watch(databaseProvider);
  final items = await db.informesEquipoDao.getAll();
  return items.map((i) => _EquipoReport(
    idGlobalInforme: i.idGlobalInforme,
    codigoInforme: i.codigoInforme,
    tecnicoIdGlobal: i.tecnicoIdGlobal,
    tecnicoNombre: i.tecnicoNombre,
    clienteNombre: i.clienteNombre,
    clienteRuc: i.clienteRuc,
    sucursalDireccion: i.sucursalDireccion,
    fechaVisita: i.fechaVisita,
    fechaInforme: i.fechaInforme,
    tipoInforme: i.tipoInforme,
    datosEspecificosJson: i.datosEspecificosJson,
    actividadesJson: i.actividadesJson,
    isLeido: i.isLeido,
  )).toList();
});

final informesEquipoDaoProvider = Provider((ref) {
  final db = ref.watch(databaseProvider);
  return db.informesEquipoDao;
});
