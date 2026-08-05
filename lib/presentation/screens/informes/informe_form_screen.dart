import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/permission_utils.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/informes_repository.dart';
import '../../../data/repositories/clientes_repository.dart';
import '../../../data/repositories/sucursales_repository.dart';
import '../../../data/repositories/empresa_config_repository.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/datasources/local/servitec_database.dart';
import '../../../services/pdf_generator_service.dart';
import '../../../injection/dependency_injection.dart';
import '../../dialogs/signature_pad_dialog.dart';

class InformeFormScreen extends ConsumerStatefulWidget {
  final InformeEntity? informe;
  final String? tecnicoIdGlobal;

  const InformeFormScreen({super.key, this.informe, this.tecnicoIdGlobal});

  @override
  ConsumerState<InformeFormScreen> createState() => _InformeFormScreenState();
}

class _ActividadItem {
  final int actividadId;
  final String descripcion;
  final TextEditingController observacionController;

  _ActividadItem({
    required this.actividadId,
    required this.descripcion,
    String observacion = '',
  }) : observacionController = TextEditingController(text: observacion);

  void dispose() => observacionController.dispose();
}

class _PreguntaItem {
  final int preguntaId;
  final String descripcion;
  final String tipoRespuesta;
  final String? opcionesSeleccion;
  final bool esObligatoria;
  final String? unidadMedida;
  final double? valorMinimo;
  final double? valorMaximo;
  final String? normaReferencia;

  final TextEditingController respuestaTextoController;
  final TextEditingController respuestaNumericaController;
  final TextEditingController observacionController;
  String? respuestaSeleccion;
  bool? isCumple;
  String? evidenciaFotoPath;

  _PreguntaItem({
    required this.preguntaId,
    required this.descripcion,
    required this.tipoRespuesta,
    this.opcionesSeleccion,
    this.esObligatoria = true,
    this.unidadMedida,
    this.valorMinimo,
    this.valorMaximo,
    this.normaReferencia,
    String? respuestaTexto,
    double? respuestaNumerica,
    this.respuestaSeleccion,
    this.isCumple,
    String observacion = '',
    this.evidenciaFotoPath,
  })  : respuestaTextoController = TextEditingController(text: respuestaTexto ?? ''),
        respuestaNumericaController =
            TextEditingController(text: respuestaNumerica?.toString() ?? ''),
        observacionController = TextEditingController(text: observacion);

  void dispose() {
    respuestaTextoController.dispose();
    respuestaNumericaController.dispose();
    observacionController.dispose();
  }
}

class _ConclusionItem {
  final TextEditingController textoController;
  _ConclusionItem({String texto = ''}) : textoController = TextEditingController(text: texto);
  void dispose() => textoController.dispose();
}

class _HallazgoItem {
  final int actividadId;
  final String descripcionActividad;
  final String observacion;
  final TextEditingController descLargaController;
  final List<String> fotos;

  _HallazgoItem({
    required this.actividadId,
    required this.descripcionActividad,
    this.observacion = '',
    String descLarga = '',
    List<String>? fotos,
  })  : descLargaController = TextEditingController(text: descLarga),
        fotos = fotos ?? [];

  void dispose() => descLargaController.dispose();
}

class _SfvCargaItem {
  final TextEditingController equipoController;
  final TextEditingController picoController;
  final TextEditingController nominalController;
  String? fotoPath;

  _SfvCargaItem({
    String equipo = '',
    String pico = '',
    String nominal = '',
    this.fotoPath,
  })  : equipoController = TextEditingController(text: equipo),
        picoController = TextEditingController(text: pico),
        nominalController = TextEditingController(text: nominal);

  void dispose() {
    equipoController.dispose();
    picoController.dispose();
    nominalController.dispose();
  }
}

class _SfvEvidenciaItem {
  final TextEditingController tituloController;
  final TextEditingController descripcionController;
  final List<String> fotos;

  _SfvEvidenciaItem({
    String titulo = '',
    String descripcion = '',
    List<String>? fotos,
  })  : tituloController = TextEditingController(text: titulo),
        descripcionController = TextEditingController(text: descripcion),
        fotos = fotos ?? [];

  void dispose() {
    tituloController.dispose();
    descripcionController.dispose();
  }
}

class _InspeccionCampoItem {
  final String clave;
  final String etiqueta;
  final String tipoInput;
  final String? opcionesJson;
  final TextEditingController controller;

  _InspeccionCampoItem({
    required this.clave,
    required this.etiqueta,
    this.tipoInput = 'text',
    this.opcionesJson,
    String initialValue = '',
  }) : controller = TextEditingController(text: initialValue);

  void dispose() => controller.dispose();
}

class _InformeFormScreenState extends ConsumerState<InformeFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _motivoController = TextEditingController();
  final _atendidoPorController = TextEditingController();
  final _descGeneralController = TextEditingController();
  final _hallazgoDescController = TextEditingController();

  int? _selectedClienteId;
  int? _selectedSucursalId;
  String _tipoInforme = '';
  String _tipoPlantilla = 'Levantamiento';
  DateTime _fechaVisita = DateTime.now();
  bool _isSaving = false;
  bool _showActividades = true;
  bool _showPreguntas = true;
  bool _showHallazgos = true;
  bool _showConclusiones = true;
  bool _showDatosEspecificos = true;
  bool _showSistemaPropuesto = true;
  bool _showInspeccionTecnica = true;
  bool _showCargas = true;
  bool _showEvidencias = true;
  bool _showConclusionSfv = true;
  bool _dataLoaded = false;
  int _porcentajeFotos = 100;

  String? _firmaTecnicoPath;
  String? _firmaClientePath;

  final List<_ActividadItem> _actividades = [];
  final List<_PreguntaItem> _preguntas = [];
  final List<_HallazgoItem> _hallazgos = [];
  final List<_ConclusionItem> _conclusiones = [];
  final Map<String, TextEditingController> _datosControllers = {};

  // SFV state
  final Map<String, TextEditingController> _sfvSistemaControllers = {};
  final List<_InspeccionCampoItem> _inspeccionCampos = [];
  final List<_SfvCargaItem> _sfvCargas = [];
  final List<_SfvEvidenciaItem> _sfvEvidencias = [];
  final List<_ConclusionItem> _sfvAdecuaciones = [];
  final List<_ConclusionItem> _sfvRecomendaciones = [];
  bool _sfvCargasAplican = false;
  String _sfvFactibilidad = '';
  List<BancoEvidenciaSfv> _bancoEvidencias = [];
  List<BancoCargaSfv> _bancoCargas = [];
  List<BancoInspeccionSfvData> _bancoInspeccion = [];

  bool get _isEditing => widget.informe != null;
  bool get _isSfv => _tipoPlantilla == 'InspeccionSFV';

  @override
  void initState() {
    super.initState();
    if (widget.informe != null) {
      _tipoInforme = widget.informe!.tipoInforme;
      _tipoPlantilla = widget.informe!.tipoPlantilla;
      _fechaVisita = widget.informe!.fechaVisita;
      _motivoController.text = widget.informe!.motivoRevision ?? '';
      _atendidoPorController.text = widget.informe!.atendidoPor ?? '';
      _selectedClienteId = widget.informe!.clienteId;
      _selectedSucursalId = widget.informe!.sucursalId;
      _loadExistingData(widget.informe!.id!);
    } else {
      _loadTecnicoProfile();
    }
    _initDatosEspecificos();
    _initSfvControllers();
    if (_isSfv) _loadSfvBancos();
    if (!_isEditing) _dataLoaded = true;
  }

  Future<void> _loadTecnicoProfile() async {
    final authRepo = ref.read(authRepositoryProvider);
    final user = await authRepo.getCurrentUser();
    if (user != null && user.firmaPath != null && user.firmaPath!.isNotEmpty) {
      if (mounted) setState(() => _firmaTecnicoPath = user.firmaPath);
    }
  }

  Future<void> _loadExistingData(int informeId) async {
    final repo = ref.read(informesRepositoryProvider);
    try {
      final actividades = await repo.getActividadesByInforme(informeId);
      final respuestas = await repo.getRespuestasByInforme(informeId);

      final bancoMap = <int, BancoActividad>{};
      final actividadesList = await repo.getBancoActividades();
      for (final a in actividadesList) {
        bancoMap[a.id] = a;
      }

      final preguntasList = await repo.getPreguntasByTipo(_tipoInforme);
      final pregMap = <int, BancoPregunta>{};
      for (final p in preguntasList) {
        pregMap[p.id] = p;
      }

      final datosMap = <String, dynamic>{};
      try {
        final datosJson = widget.informe!.datosEspecificosJson;
        if (datosJson.isNotEmpty && datosJson != '{}') {
          datosMap.addAll(jsonDecode(datosJson) as Map<String, dynamic>);
        }
      } catch (_) {}

      String? firmaTecnicaCargada;
      if (datosMap['firma_tecnico_path'] is String) {
        firmaTecnicaCargada = datosMap['firma_tecnico_path'] as String;
      } else {
        final user = await ref.read(authRepositoryProvider).getCurrentUser();
        if (user?.firmaPath != null && user!.firmaPath!.isNotEmpty) {
          firmaTecnicaCargada = user.firmaPath;
        }
      }

      setState(() {
        for (final a in actividades) {
          final desc = bancoMap[a.actividadId]?.descripcionActividad ?? 'Actividad #${a.actividadId}';
          _actividades.add(_ActividadItem(
            actividadId: a.actividadId,
            descripcion: desc,
            observacion: a.observacion,
          ));
        }

        _descGeneralController.text = datosMap['descripcion_general']?.toString() ?? '';
        _hallazgoDescController.text = datosMap['hallazgo_descripcion']?.toString() ?? '';

        final hallazgosData = datosMap['actividad_hallazgos'] as Map<String, dynamic>?;
        for (final a in _actividades) {
          final hData = hallazgosData?[a.actividadId.toString()] as Map<String, dynamic>?;
          _hallazgos.add(_HallazgoItem(
            actividadId: a.actividadId,
            descripcionActividad: a.descripcion,
            observacion: a.observacionController.text,
            descLarga: hData?['descripcion_larga']?.toString() ?? '',
            fotos: hData?['fotos'] != null
                ? List<String>.from(hData!['fotos'] as List)
                : null,
          ));
        }

        for (final r in respuestas) {
          final p = pregMap[r.preguntaId];
          _preguntas.add(_PreguntaItem(
            preguntaId: r.preguntaId,
            descripcion: p?.descripcionPregunta ?? 'Pregunta #${r.preguntaId}',
            tipoRespuesta: p?.tipoRespuesta ?? 'TextoLibre',
            opcionesSeleccion: p?.opcionesSeleccion,
            esObligatoria: p?.esObligatoria ?? true,
            unidadMedida: p?.unidadMedida,
            valorMinimo: p?.valorMinimo,
            valorMaximo: p?.valorMaximo,
            normaReferencia: p?.normaReferencia,
            respuestaTexto: r.respuestaTexto,
            respuestaNumerica: r.respuestaNumerica,
            respuestaSeleccion: r.respuestaSeleccion,
            isCumple: r.isCumple,
            observacion: r.observacion ?? '',
            evidenciaFotoPath: r.evidenciaFotoPath,
          ));
        }

        final conclusionesList = datosMap['conclusiones'] as List<dynamic>?;
        if (conclusionesList != null) {
          for (final c in conclusionesList) {
            _conclusiones.add(_ConclusionItem(texto: c.toString()));
          }
        }

        if (firmaTecnicaCargada != null) {
          _firmaTecnicoPath = firmaTecnicaCargada;
        }
        if (datosMap['firma_cliente_path'] is String) {
          _firmaClientePath = datosMap['firma_cliente_path'] as String;
        }
        _porcentajeFotos = datosMap['porcentaje_fotos'] is int
            ? datosMap['porcentaje_fotos'] as int
            : 100;

        for (final entry in datosMap.entries) {
          if (_datosControllers.containsKey(entry.key)) {
            _datosControllers[entry.key]!.text = entry.value?.toString() ?? '';
          }
        }

        // SFV data
        _loadSfvDataFromJson(datosMap);

        _dataLoaded = true;
      });
    } catch (_) {
      if (mounted) setState(() => _dataLoaded = true);
    }
  }

  void _syncHallazgos() {
    if (!_dataLoaded) return;
    final existingIds = _hallazgos.map((h) => h.actividadId).toSet();
    final currentIds = _actividades.map((a) => a.actividadId).toSet();

    for (final a in _actividades) {
      if (!existingIds.contains(a.actividadId)) {
        _hallazgos.add(_HallazgoItem(
          actividadId: a.actividadId,
          descripcionActividad: a.descripcion,
          observacion: a.observacionController.text,
        ));
      }
    }

    _hallazgos.removeWhere((h) => !currentIds.contains(h.actividadId));
  }

  void _initDatosEspecificos() {
    final fields = _getDatosFields(_tipoInforme);
    for (final field in fields) {
      _datosControllers.putIfAbsent(field.key, () => TextEditingController());
    }
  }

  // =============================================
  // SFV INIT & LOAD
  // =============================================

  static const _sfvSistemaFields = [
    MapEntry('tipo_sistema', 'TIPO DE SISTEMA'),
    MapEntry('capacidad_sistema', 'CAPACIDAD DE SISTEMA'),
    MapEntry('no_baterias', 'NO. DE BATERIAS'),
    MapEntry('potencia_paneles', 'POTENCIA DE PANELES'),
    MapEntry('no_paneles', 'NO. DE PANELES'),
  ];

  void _initSfvControllers() {
    for (final f in _sfvSistemaFields) {
      _sfvSistemaControllers.putIfAbsent(f.key, () => TextEditingController());
    }
  }

  Future<void> _loadSfvBancos() async {
    final repo = ref.read(informesRepositoryProvider);
    final evidencias = await repo.getBancoEvidenciasSfv();
    final cargas = await repo.getBancoCargasSfv();
    final inspeccion = await repo.getBancoInspeccionSfv();
    if (mounted) {
      setState(() {
        _bancoEvidencias = evidencias;
        _bancoCargas = cargas;
        _bancoInspeccion = inspeccion;
      });
    }
  }

  void _loadSfvDataFromJson(Map<String, dynamic> datosMap) {
    final sistema = datosMap['sistema_propuesto'] as Map<String, dynamic>?;
    if (sistema != null) {
      for (final f in _sfvSistemaFields) {
        _sfvSistemaControllers[f.key]?.text = sistema[f.key]?.toString() ?? '';
      }
    }

    final inspeccion = datosMap['inspeccion_tecnica'];
    if (inspeccion is List) {
      for (final item in inspeccion) {
        final m = item as Map<String, dynamic>;
        _inspeccionCampos.add(_InspeccionCampoItem(
          clave: m['clave']?.toString() ?? 'campo_${_inspeccionCampos.length}',
          etiqueta: m['etiqueta']?.toString() ?? 'Campo',
          tipoInput: m['tipo_input']?.toString() ?? 'text',
          opcionesJson: m['opciones_json']?.toString(),
          initialValue: m['valor']?.toString() ?? '',
        ));
      }
    } else if (inspeccion is Map) {
      // Backward compat: old format {clave: valor}
      for (final entry in (inspeccion as Map<String, dynamic>).entries) {
        final clave = entry.key;
        final valor = entry.value?.toString() ?? '';
        final banco = _bancoInspeccion.where((b) => b.clave == clave).firstOrNull;
        _inspeccionCampos.add(_InspeccionCampoItem(
          clave: clave,
          etiqueta: banco?.etiqueta ?? clave,
          tipoInput: banco?.tipoInput ?? 'text',
          opcionesJson: banco?.opciones,
          initialValue: valor,
        ));
      }
    }

    _sfvCargasAplican = datosMap['cargas_aplica'] == true;
    final cargasList = datosMap['cargas_respaldar'] as List<dynamic>?;
    if (cargasList != null) {
      for (final c in cargasList) {
        final m = c as Map<String, dynamic>;
        _sfvCargas.add(_SfvCargaItem(
          equipo: m['equipo']?.toString() ?? '',
          pico: m['pico']?.toString() ?? '',
          nominal: m['nominal']?.toString() ?? '',
          fotoPath: m['foto']?.toString(),
        ));
      }
    }

    final evidenciasList = datosMap['evidencias_fotograficas'] as List<dynamic>?;
    if (evidenciasList != null) {
      for (final e in evidenciasList) {
        final m = e as Map<String, dynamic>;
        _sfvEvidencias.add(_SfvEvidenciaItem(
          titulo: m['titulo']?.toString() ?? '',
          descripcion: m['descripcion']?.toString() ?? '',
          fotos: m['fotos'] != null ? List<String>.from(m['fotos'] as List) : null,
        ));
      }
    }

    _sfvFactibilidad = datosMap['factibilidad']?.toString() ?? '';

    final adecList = datosMap['adecuaciones'] as List<dynamic>?;
    if (adecList != null) {
      for (final a in adecList) {
        _sfvAdecuaciones.add(_ConclusionItem(texto: a.toString()));
      }
    }

    final recList = datosMap['recomendaciones'] as List<dynamic>?;
    if (recList != null) {
      for (final r in recList) {
        _sfvRecomendaciones.add(_ConclusionItem(texto: r.toString()));
      }
    }
  }

  List<MapEntry<String, String>> _getDatosFields(String tipo) {
    switch (tipo) {
      case 'Residencial':
        return [
          const MapEntry('medidor_cantidad', 'Cantidad de Medidores'),
          const MapEntry('medidor_tipo', 'Tipo de Medidor'),
          const MapEntry('medidor_marca', 'Marca'),
          const MapEntry('medidor_calibre', 'Calibre (A)'),
          const MapEntry('acometida_tipo', 'Tipo de Acometida'),
          const MapEntry('acometida_material', 'Material'),
          const MapEntry('acometida_estado', 'Estado'),
          const MapEntry('carga_contratada', 'Carga Contratada (kW)'),
        ];
      case 'Comercial':
        return [
          const MapEntry('transformador_cantidad', 'Cantidad de Transformadores'),
          const MapEntry('transformador_kva', 'Capacidad (kVA)'),
          const MapEntry('tablero_cantidad', 'Cantidad de Tableros'),
          const MapEntry('tablero_tipo', 'Tipo de Tablero'),
          const MapEntry('acometida_tipo', 'Tipo de Acometida'),
          const MapEntry('acometida_calibre', 'Calibre'),
          const MapEntry('carga_total', 'Carga Total Instalada (kW)'),
          const MapEntry('factor_potencia', 'Factor de Potencia'),
        ];
      case 'Industrial':
        return [
          const MapEntry('transformador_cantidad', 'Cantidad de Transformadores'),
          const MapEntry('transformador_kva_total', 'Capacidad Total (kVA)'),
          const MapEntry('carga_critica_descripcion', 'Descripcion Cargas Criticas'),
          const MapEntry('carga_critica_kw', 'Potencia Cargas Criticas (kW)'),
          const MapEntry('diagrama_unifilar', 'Diagrama Unifilar (ruta)'),
          const MapEntry('protecciones_tipo', 'Tipo de Protecciones'),
          const MapEntry('factor_potencia', 'Factor de Potencia'),
          const MapEntry('demanda_maxima', 'Demanda Maxima (kW)'),
        ];
      default:
        return [];
    }
  }

  void _rebuildDatosEspecificos() {
    setState(() {
      final oldKeys = _datosControllers.keys.toList();
      final newFields = _getDatosFields(_tipoInforme);
      final newKeys = newFields.map((e) => e.key).toSet();
      for (final key in oldKeys) {
        if (!newKeys.contains(key)) {
          _datosControllers[key]?.dispose();
          _datosControllers.remove(key);
        }
      }
      for (final field in newFields) {
        _datosControllers.putIfAbsent(field.key, () => TextEditingController());
      }
    });
  }

  @override
  void dispose() {
    _motivoController.dispose();
    _atendidoPorController.dispose();
    _descGeneralController.dispose();
    _hallazgoDescController.dispose();
    for (final a in _actividades) {
      a.dispose();
    }
    for (final p in _preguntas) {
      p.dispose();
    }
    for (final h in _hallazgos) {
      h.dispose();
    }
    for (final c in _conclusiones) {
      c.dispose();
    }
    for (final c in _datosControllers.values) {
      c.dispose();
    }
    for (final c in _sfvSistemaControllers.values) {
      c.dispose();
    }
    for (final c in _inspeccionCampos) {
      c.dispose();
    }
    for (final c in _sfvCargas) {
      c.dispose();
    }
    for (final e in _sfvEvidencias) {
      e.dispose();
    }
    for (final c in _sfvAdecuaciones) {
      c.dispose();
    }
    for (final c in _sfvRecomendaciones) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Informe' : 'Nuevo Informe'),
        actions: [
          if (_isEditing)
            IconButton(
              icon: const Icon(Icons.picture_as_pdf),
              onPressed: _generarPDF,
              tooltip: 'Generar PDF',
            ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!_isEditing) _buildPlantillaSelector(),
                if (!_isEditing) const SizedBox(height: 16),
                _buildTipoInformeDisplay(),
                const SizedBox(height: 16),
                _buildClienteSelector(),
                const SizedBox(height: 16),
                if (_selectedClienteId != null) _buildSucursalSelector(),
                const SizedBox(height: 16),
                _buildFechaSelector(),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _atendidoPorController,
                  decoration: const InputDecoration(
                    labelText: 'Atendido por',
                    hintText: 'Nombre de quien atendio la visita',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                if (_isEditing) ...[
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _motivoController,
                    decoration: const InputDecoration(
                      labelText: 'Motivo de Revision',
                      prefixIcon: Icon(Icons.edit_note),
                    ),
                    maxLines: 2,
                  ),
                ],
                const SizedBox(height: 24),
                if (_isSfv) ...[
                  _buildSistemaPropuestoSection(),
                  const SizedBox(height: 24),
                  _buildInspeccionTecnicaSection(),
                  const SizedBox(height: 24),
                  _buildCargasRespaldarSection(),
                  const SizedBox(height: 24),
                  _buildEvidenciasFotograficasSection(),
                  const SizedBox(height: 24),
                  _buildConclusionSfvSection(),
                ] else ...[
                  _buildActividadesSection(),
                  const SizedBox(height: 24),
                  _buildPreguntasSection(),
                  if (_actividades.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    _buildHallazgosSection(),
                  ],
                  const SizedBox(height: 24),
                  _buildConclusionesSection(),
                  const SizedBox(height: 24),
                  _buildDatosEspecificosSection(),
                ],
                const SizedBox(height: 24),
                _buildFirmasSection(),
                const SizedBox(height: 24),
                _buildFotoSizeSelector(),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: _isSaving ? null : _save,
                  icon: _isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_isEditing ? 'Actualizar Informe' : 'Crear Informe'),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // =============================================
  // PLANTILLA SELECTOR
  // =============================================

  Widget _buildPlantillaSelector() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Seleccione el tipo de plantilla',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    )),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildPlantillaCard(
                    title: 'Levantamiento de Informacion',
                    subtitle: 'Informe tecnico general',
                    icon: Icons.description,
                    isSelected: _tipoPlantilla == 'Levantamiento',
                    onTap: () => setState(() {
                      _tipoPlantilla = 'Levantamiento';
                      _initSfvControllers();
                    }),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildPlantillaCard(
                    title: 'Inspeccion SFV',
                    subtitle: 'Sistema Fotovoltaico',
                    icon: Icons.solar_power,
                    isSelected: _tipoPlantilla == 'InspeccionSFV',
                    onTap: () {
                      setState(() => _tipoPlantilla = 'InspeccionSFV');
                      _initSfvControllers();
                      _loadSfvBancos();
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlantillaCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? AppColors.primary.withValues(alpha: 0.08) : null,
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: isSelected ? AppColors.primary : AppColors.textSecondary),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                )),
            const SizedBox(height: 4),
            Text(subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _buildTipoInformeDisplay() {
    if (_tipoInforme.isEmpty) return const SizedBox.shrink();
    final icon = switch (_tipoInforme) {
      'Residencial' => Icons.home,
      'Comercial' => Icons.store,
      'Industrial' => Icons.factory,
      _ => Icons.description,
    };
    return Card(
      color: AppColors.primary.withValues(alpha: 0.08),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text('Tipo de Informe: $_tipoInforme'),
        subtitle: Text(_isSfv
            ? 'Plantilla: Inspeccion SFV - Derivado del tipo de cliente'
            : 'Plantilla: Levantamiento - Derivado del tipo de cliente'),
        trailing: const Icon(Icons.lock_outline, size: 18, color: AppColors.textSecondary),
      ),
    );
  }

  Widget _buildClienteSelector() {
    final repo = ref.watch(clientesRepositoryProvider);
    return FutureBuilder(
      future: repo.getAll(),
      builder: (context, snap) {
        if (!snap.hasData) return const LinearProgressIndicator();
        final clientes = snap.data!;
        return DropdownButtonFormField<int>(
          initialValue: _selectedClienteId,
          decoration: const InputDecoration(
            labelText: 'Cliente',
            prefixIcon: Icon(Icons.person),
          ),
          items: clientes
              .map((c) => DropdownMenuItem(value: c.id, child: Text(c.nombreCliente)))
              .toList(),
          onChanged: (id) async {
            if (id == _selectedClienteId) return;
            final cliente = await repo.getById(id!);
            setState(() {
              _selectedClienteId = id;
              _selectedSucursalId = null;
              _tipoInforme = cliente?.tipoCliente ?? '';
            });
            _rebuildDatosEspecificos();
          },
          validator: (v) => v == null ? 'Seleccione un cliente' : null,
        );
      },
    );
  }

  Widget _buildSucursalSelector() {
    final repo = ref.watch(sucursalesRepositoryProvider);
    return FutureBuilder(
      future: repo.getByCliente(_selectedClienteId!),
      builder: (context, snap) {
        if (!snap.hasData) return const LinearProgressIndicator();
        final sucursales = snap.data as List<SucursalEntity>;
        if (sucursales.isEmpty) {
          return const Card(
            child: ListTile(
              leading: Icon(Icons.warning, color: AppColors.warning),
              title: Text('Sin sucursales'),
              subtitle: Text('Agregue sucursales al cliente'),
            ),
          );
        }
        return DropdownButtonFormField<int>(
          initialValue: _selectedSucursalId,
          decoration: const InputDecoration(
            labelText: 'Sucursal / Ubicacion',
            prefixIcon: Icon(Icons.location_on),
          ),
          items: sucursales
              .map((s) => DropdownMenuItem(value: s.id, child: Text(s.direccion)))
              .toList(),
          onChanged: (id) {
            if (id != _selectedSucursalId) setState(() => _selectedSucursalId = id);
          },
          validator: (v) => v == null ? 'Seleccione una sucursal' : null,
        );
      },
    );
  }

  Widget _buildFechaSelector() => InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: _fechaVisita,
            firstDate: DateTime(2020),
            lastDate: DateTime.now(),
          );
          if (date != null) setState(() => _fechaVisita = date);
        },
        child: InputDecorator(
          decoration: const InputDecoration(
            labelText: 'Fecha de Visita',
            prefixIcon: Icon(Icons.calendar_today),
          ),
          child: Text(FormatUtils.formatDate(_fechaVisita)),
        ),
      );

  // =============================================
  // ACTIVIDADES SECTION
  // =============================================

  Widget _buildActividadesSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showActividades = !_showActividades),
              child: Row(
                children: [
                  Icon(
                    _showActividades ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Actividades Realizadas (${_actividades.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            if (_showActividades) ...[
              const Divider(),
              if (_actividades.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      'No hay actividades seleccionadas',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
              ..._actividades.asMap().entries.map((entry) => _buildActividadItem(entry.key, entry.value)),
              const SizedBox(height: 8),
              Center(
                child: TextButton.icon(
                  onPressed: _showAddActividadDialog,
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar Actividad'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActividadItem(int index, _ActividadItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.check_circle, size: 18, color: AppColors.success),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.descripcion,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                        onPressed: () {
                          setState(() {
                            item.dispose();
                            _actividades.removeAt(index);
                            _syncHallazgos();
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: item.observacionController,
                    decoration: const InputDecoration(
                      hintText: 'Observacion (opcional)',
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showAddActividadDialog() async {
    final repo = ref.read(informesRepositoryProvider);

    List<BancoActividad> all;
    try {
      all = await repo.getBancoActividades();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar actividades: $e'), backgroundColor: AppColors.error),
        );
      }
      return;
    }

    if (!mounted) return;
    final controller = TextEditingController();
    List<BancoActividad> filtered = all;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Seleccionar Actividad'),
          content: SizedBox(
            width: 400,
            height: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Buscar actividad...',
                    prefixIcon: Icon(Icons.search),
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) {
                    setDialogState(() {
                      filtered = all
                          .where((a) => a.descripcionActividad
                              .toLowerCase()
                              .contains(v.toLowerCase()))
                          .toList();
                    });
                  },
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            controller.text.isEmpty
                                ? 'No hay actividades disponibles'
                                : 'Sin resultados para "${controller.text}"',
                            style: const TextStyle(color: AppColors.textSecondary),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (ctx, i) {
                            final a = filtered[i];
                            final alreadySelected =
                                _actividades.any((x) => x.actividadId == a.id);
                            return ListTile(
                              leading: Icon(
                                alreadySelected ? Icons.check_box : Icons.check_box_outline_blank,
                                color: alreadySelected ? AppColors.success : null,
                              ),
                              title: Text(a.descripcionActividad),
                              enabled: !alreadySelected,
                              onTap: alreadySelected
                                  ? null
                                  : () {
                                      setState(() {
                                        _actividades.add(_ActividadItem(
                                          actividadId: a.id,
                                          descripcion: a.descripcionActividad,
                                        ));
                                        _syncHallazgos();
                                      });
                                      Navigator.pop(ctx);
                                    },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
  }

  // =============================================
  // PREGUNTAS SECTION
  // =============================================

  Widget _buildPreguntasSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showPreguntas = !_showPreguntas),
              child: Row(
                children: [
                  Icon(
                    _showPreguntas ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Preguntas / Checklist (${_preguntas.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: _showAddPreguntaDialog,
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Agregar'),
                  ),
                ],
              ),
            ),
            if (_showPreguntas) ...[
              const Divider(),
              if (_preguntas.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      'No hay preguntas seleccionadas.\nToque "Agregar" para anadir',
                      style: TextStyle(color: AppColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ..._preguntas.asMap().entries.map(
                    (entry) => _buildPreguntaItem(entry.key, entry.value),
                  ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _showAddPreguntaDialog() async {
    if (_tipoInforme.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Seleccione un cliente primero'), backgroundColor: AppColors.warning),
      );
      return;
    }

    final repo = ref.read(informesRepositoryProvider);
    List<BancoPregunta> all;
    try {
      all = await repo.getPreguntasByTipo(_tipoInforme);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al cargar preguntas: $e'), backgroundColor: AppColors.error),
        );
      }
      return;
    }

    if (!mounted) return;
    final controller = TextEditingController();
    List<BancoPregunta> filtered = all;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Agregar Pregunta'),
          content: SizedBox(
            width: 400,
            height: 500,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Buscar pregunta...',
                    prefixIcon: Icon(Icons.search),
                    isDense: true,
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) {
                    setDialogState(() {
                      filtered = all
                          .where((p) => p.descripcionPregunta
                              .toLowerCase()
                              .contains(v.toLowerCase()))
                          .toList();
                    });
                  },
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            controller.text.isEmpty
                                ? 'No hay preguntas disponibles para $_tipoInforme'
                                : 'Sin resultados para "${controller.text}"',
                            style: const TextStyle(color: AppColors.textSecondary),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (ctx, i) {
                            final p = filtered[i];
                            final alreadySelected =
                                _preguntas.any((x) => x.preguntaId == p.id);
                            return ListTile(
                              leading: Icon(
                                alreadySelected ? Icons.check_box : Icons.check_box_outline_blank,
                                color: alreadySelected ? AppColors.success : null,
                              ),
                              title: Text(p.descripcionPregunta, maxLines: 2),
                              subtitle: Text('${p.categoria} - ${p.tipoRespuesta}',
                                  style: const TextStyle(fontSize: 12)),
                              enabled: !alreadySelected,
                              onTap: alreadySelected
                                  ? null
                                  : () {
                                      setState(() {
                                        _preguntas.add(_PreguntaItem(
                                          preguntaId: p.id,
                                          descripcion: p.descripcionPregunta,
                                          tipoRespuesta: p.tipoRespuesta,
                                          opcionesSeleccion: p.opcionesSeleccion,
                                          esObligatoria: p.esObligatoria,
                                          unidadMedida: p.unidadMedida,
                                          valorMinimo: p.valorMinimo,
                                          valorMaximo: p.valorMaximo,
                                          normaReferencia: p.normaReferencia,
                                        ));
                                      });
                                      Navigator.pop(ctx);
                                    },
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancelar'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
  }

  Widget _buildPreguntaItem(int index, _PreguntaItem item) {
    final isObligatoria = item.esObligatoria;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.normaReferencia != null && item.normaReferencia!.isNotEmpty)
                  Flexible(
                    child: Chip(
                      label: Text(item.normaReferencia!, style: const TextStyle(fontSize: 10), overflow: TextOverflow.ellipsis),
                      visualDensity: VisualDensity.compact,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                const SizedBox(width: 8),
                Expanded(
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        item.descripcion,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: isObligatoria ? null : AppColors.textSecondary,
                        ),
                      ),
                      if (!isObligatoria)
                        const Text(' (opcional)',
                            style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                  onPressed: () {
                    setState(() {
                      item.dispose();
                      _preguntas.removeAt(index);
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            _buildRespuestaWidget(item),
            const SizedBox(height: 8),
            TextField(
              controller: item.observacionController,
              decoration: const InputDecoration(
                hintText: 'Observacion',
                isDense: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                border: OutlineInputBorder(),
              ),
              maxLines: 1,
            ),
            if (item.unidadMedida != null || item.valorMinimo != null || item.valorMaximo != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  [
                    if (item.unidadMedida != null) 'Unidad: ${item.unidadMedida}',
                    if (item.valorMinimo != null) 'Min: ${item.valorMinimo}',
                    if (item.valorMaximo != null) 'Max: ${item.valorMaximo}',
                  ].join(' | '),
                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRespuestaWidget(_PreguntaItem item) {
    switch (item.tipoRespuesta) {
      case 'SiNo':
      case 'CumpleNoCumple':
        return SwitchListTile(
          title: Text(item.isCumple == true ? 'Si / Cumple' : 'No / No Cumple'),
          value: item.isCumple ?? false,
          onChanged: (v) => setState(() => item.isCumple = v),
          dense: true,
          contentPadding: EdgeInsets.zero,
        );
      case 'Numerico':
        return TextFormField(
          controller: item.respuestaNumericaController,
          decoration: InputDecoration(
            labelText: 'Valor${item.unidadMedida != null ? ' (${item.unidadMedida})' : ''}',
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: const OutlineInputBorder(),
          ),
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          validator: (v) {
            if (v != null && v.isNotEmpty) {
              final val = double.tryParse(v);
              if (val == null) return 'Valor numerico invalido';
              if (item.valorMinimo != null && val < item.valorMinimo!) {
                return 'Minimo: ${item.valorMinimo}';
              }
              if (item.valorMaximo != null && val > item.valorMaximo!) {
                return 'Maximo: ${item.valorMaximo}';
              }
            } else if (item.esObligatoria) {
              return 'Campo obligatorio';
            }
            return null;
          },
        );
      case 'Seleccion':
        if (item.opcionesSeleccion == null || item.opcionesSeleccion!.isEmpty) {
          return const Text('Sin opciones definidas',
              style: TextStyle(color: AppColors.textSecondary));
        }
        final opciones = item.opcionesSeleccion!
            .split(',')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();
        return DropdownButtonFormField<String>(
          initialValue: item.respuestaSeleccion,
          decoration: const InputDecoration(
            labelText: 'Seleccionar',
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(),
          ),
          items: opciones
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) {
            if (v != item.respuestaSeleccion) setState(() => item.respuestaSeleccion = v);
          },
          validator: (v) => v == null && item.esObligatoria ? 'Seleccione una opcion' : null,
        );
      case 'FotoObligatoria':
        return Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            ElevatedButton.icon(
              onPressed: () => _pickPhotoForPregunta(item),
              icon: const Icon(Icons.camera_alt, size: 18),
              label: Text(item.evidenciaFotoPath != null ? 'Re-tomar' : 'Tomar Foto'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.tertiary,
                foregroundColor: Colors.white,
              ),
            ),
            if (item.evidenciaFotoPath != null)
              GestureDetector(
                onTap: () => _previewPhoto(item.evidenciaFotoPath!),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.file(File(item.evidenciaFotoPath!), width: 40, height: 40, fit: BoxFit.cover),
                ),
              ),
          ],
        );
      case 'TextoLibre':
      default:
        return TextFormField(
          controller: item.respuestaTextoController,
          decoration: const InputDecoration(
            hintText: 'Respuesta',
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(),
          ),
          maxLines: 2,
          validator: (v) {
            if ((v == null || v.trim().isEmpty) && item.esObligatoria) {
              return 'Campo obligatorio';
            }
            return null;
          },
        );
    }
  }

  // =============================================
  // HALLAZGOS SECTION
  // =============================================

  Widget _buildHallazgosSection() {
    _syncHallazgos();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showHallazgos = !_showHallazgos),
              child: Row(
                children: [
                  Icon(
                    _showHallazgos ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Hallazgos y Observaciones',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            if (_showHallazgos) ...[
              const Divider(),
              TextField(
                controller: _descGeneralController,
                decoration: const InputDecoration(
                  labelText: 'Descripcion General de Actividades',
                  hintText: 'Describa las actividades realizadas de forma general...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _hallazgoDescController,
                decoration: const InputDecoration(
                  labelText: 'Descripcion de Hallazgos',
                  hintText: 'Describa los hallazgos encontrados durante la inspeccion...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              const Text('Detalle por Actividad:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ..._hallazgos.asMap().entries.map(
                    (entry) => _buildHallazgoItem(entry.key, entry.value),
                  ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildHallazgoItem(int index, _HallazgoItem item) {
    final letra = String.fromCharCode(97 + index);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.primary,
                  child: Text(letra.toUpperCase(),
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.descripcionActividad,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      if (item.observacion.isNotEmpty)
                        Text('Obs: ${item.observacion}',
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: item.descLargaController,
              decoration: const InputDecoration(
                labelText: 'Descripcion detallada',
                hintText: 'Describa el hallazgo en detalle...',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 4,
            ),
            const SizedBox(height: 8),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 4,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _pickPhotoForHallazgo(item),
                  icon: const Icon(Icons.camera_alt, size: 18),
                  label: const Text('Adjuntar Foto'),
                ),
                if (item.fotos.isNotEmpty) ...[
                  Text('${item.fotos.length} foto(s)', style: const TextStyle(fontSize: 12)),
                  ...item.fotos.map((f) => GestureDetector(
                    onTap: () => _previewPhoto(f),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: Image.file(File(f), width: 48, height: 48, fit: BoxFit.cover),
                    ),
                  )),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =============================================
  // CONCLUSIONES Y RECOMENDACIONES SECTION
  // =============================================

  Widget _buildConclusionesSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showConclusiones = !_showConclusiones),
              child: Row(
                children: [
                  Icon(
                    _showConclusiones ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Conclusiones y Recomendaciones (${_conclusiones.length})',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            if (_showConclusiones) ...[
              const Divider(),
              if (_conclusiones.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text(
                      'No hay conclusiones agregadas',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ),
              ..._conclusiones.asMap().entries.map(
                    (entry) => _buildConclusionItem(entry.key, entry.value),
                  ),
              const SizedBox(height: 8),
              Center(
                child: TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _conclusiones.add(_ConclusionItem());
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar Conclusion / Recomendacion'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildConclusionItem(int index, _ConclusionItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primary,
              child: Text('${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: item.textoController,
                decoration: const InputDecoration(
                  hintText: 'Escriba una conclusion o recomendacion...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
              onPressed: () {
                setState(() {
                  item.dispose();
                  _conclusiones.removeAt(index);
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // =============================================
  // DATOS ESPECIFICOS SECTION
  // =============================================

  Widget _buildDatosEspecificosSection() {
    final fields = _getDatosFields(_tipoInforme);
    if (fields.isEmpty) return const SizedBox.shrink();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showDatosEspecificos = !_showDatosEspecificos),
              child: Row(
                children: [
                  Icon(
                    _showDatosEspecificos ? Icons.expand_less : Icons.expand_more,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Datos Especificos - $_tipoInforme',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            if (_showDatosEspecificos) ...[
              const Divider(),
              ...fields.map((field) {
                final controller = _datosControllers[field.key]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      labelText: field.value,
                      isDense: true,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  // =============================================
  // SFV: SISTEMA PROPUESTO SECTION
  // =============================================

  Widget _buildSistemaPropuestoSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showSistemaPropuesto = !_showSistemaPropuesto),
              child: Row(
                children: [
                  Icon(_showSistemaPropuesto ? Icons.expand_less : Icons.expand_more, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Icon(Icons.solar_power, size: 20, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Sistema Propuesto',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            if (_showSistemaPropuesto) ...[
              const Divider(),
              ..._sfvSistemaFields.map((f) {
                final controller = _sfvSistemaControllers[f.key]!;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextFormField(
                    controller: controller,
                    decoration: InputDecoration(
                      labelText: f.value,
                      isDense: true,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  // =============================================
  // SFV: INSPECCION TECNICA SECTION
  // =============================================

  Widget _buildInspeccionTecnicaSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showInspeccionTecnica = !_showInspeccionTecnica),
              child: Row(
                children: [
                  Icon(_showInspeccionTecnica ? Icons.expand_less : Icons.expand_more, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Icon(Icons.engineering, size: 20, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Inspeccion Tecnica (${_inspeccionCampos.length})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            if (_showInspeccionTecnica) ...[
              const Divider(),
              if (_inspeccionCampos.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text('No hay campos agregados. Use "Agregar Campo" o "Desde Banco".',
                        style: TextStyle(color: AppColors.textSecondary), textAlign: TextAlign.center),
                  ),
                ),
              ..._inspeccionCampos.asMap().entries.map((e) {
                final index = e.key;
                final item = e.value;
                final opciones = _parseOpcionesJson(item.opcionesJson);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: item.tipoInput == 'dropdown' && opciones.isNotEmpty
                            ? DropdownButtonFormField<String>(
                                initialValue: opciones.contains(item.controller.text) ? item.controller.text : null,
                                decoration: InputDecoration(
                                  labelText: item.etiqueta,
                                  isDense: true,
                                  border: const OutlineInputBorder(),
                                ),
                                items: opciones
                                    .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                                    .toList(),
                                onChanged: (v) {
                                  if (v != null && v != item.controller.text) {
                                    setState(() => item.controller.text = v);
                                  }
                                },
                              )
                            : TextFormField(
                                controller: item.controller,
                                decoration: InputDecoration(
                                  labelText: item.etiqueta,
                                  isDense: true,
                                  border: const OutlineInputBorder(),
                                ),
                              ),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                        onPressed: () {
                          setState(() {
                            item.dispose();
                            _inspeccionCampos.removeAt(index);
                          });
                        },
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: _addCustomInspeccionCampo,
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar Campo'),
                  ),
                  TextButton.icon(
                    onPressed: _bancoInspeccion.isEmpty ? null : _addInspeccionFromBanco,
                    icon: const Icon(Icons.library_add),
                    label: const Text('Desde Banco'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _addCustomInspeccionCampo() async {
    final etiquetaCtrl = TextEditingController();
    final claveCtrl = TextEditingController();
    String tipoInput = 'text';
    String opcionesTexto = '';

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSt) => AlertDialog(
          title: const Text('Agregar Campo de Inspeccion'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: etiquetaCtrl,
                  decoration: const InputDecoration(labelText: 'Etiqueta (visible en el informe)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: claveCtrl,
                  decoration: const InputDecoration(labelText: 'Clave (identificador unico)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tipoInput,
                  decoration: const InputDecoration(labelText: 'Tipo de campo', border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'text', child: Text('Texto libre')),
                    DropdownMenuItem(value: 'dropdown', child: Text('Dropdown')),
                  ],
                  onChanged: (v) {
                    if (v != null && v != tipoInput) setSt(() => tipoInput = v);
                  },
                ),
                if (tipoInput == 'dropdown') ...[
                  const SizedBox(height: 12),
                  TextField(
                    decoration: const InputDecoration(
                      labelText: 'Opciones (separadas por coma)',
                      hintText: 'SI, NO',
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => opcionesTexto = v,
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () {
                final et = etiquetaCtrl.text.trim();
                final cl = claveCtrl.text.trim();
                if (et.isEmpty || cl.isEmpty) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    const SnackBar(content: Text('Etiqueta y clave son obligatorios'), backgroundColor: Colors.orange),
                  );
                  return;
                }
                Navigator.pop(ctx, true);
              },
              child: const Text('Agregar'),
            ),
          ],
        ),
      ),
    );

    etiquetaCtrl.dispose();
    claveCtrl.dispose();

    if (result == true) {
      String? opcionesJson;
      if (tipoInput == 'dropdown' && opcionesTexto.trim().isNotEmpty) {
        final opts = opcionesTexto.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
        opcionesJson = jsonEncode(opts);
      }
      setState(() {
        _inspeccionCampos.add(_InspeccionCampoItem(
          etiqueta: etiquetaCtrl.text.trim(),
          clave: claveCtrl.text.trim(),
          tipoInput: tipoInput,
          opcionesJson: opcionesJson,
        ));
      });
    }
  }

  Future<void> _addInspeccionFromBanco() async {
    final selectedSet = <int>{};
    final searchCtrl = TextEditingController();
    String searchQuery = '';

    final selected = await showDialog<List<BancoInspeccionSfvData>>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSt) {
          final filtered = searchQuery.isEmpty
              ? _bancoInspeccion
              : _bancoInspeccion
                  .where((b) => b.etiqueta.toLowerCase().contains(searchQuery.toLowerCase()) ||
                      b.clave.toLowerCase().contains(searchQuery.toLowerCase()))
                  .toList();

          return AlertDialog(
            title: const Text('Seleccionar del banco'),
            content: SizedBox(
              width: double.maxFinite,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: searchCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Buscar...',
                      prefixIcon: Icon(Icons.search),
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (v) => setSt(() => searchQuery = v),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 250),
                    child: filtered.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(child: Text('Sin resultados', style: TextStyle(color: AppColors.textSecondary))),
                          )
                        : ListView.builder(
                            shrinkWrap: true,
                            itemCount: filtered.length,
                            itemBuilder: (_, i) {
                              final b = filtered[i];
                              final originalIndex = _bancoInspeccion.indexOf(b);
                              final alreadyAdded = _inspeccionCampos.any((c) => c.clave == b.clave);
                              return ListTile(
                                leading: Checkbox(
                                  value: selectedSet.contains(originalIndex),
                                  onChanged: alreadyAdded ? null : (v) {
                                    setSt(() {
                                      if (v == true) {
                                        selectedSet.add(originalIndex);
                                      } else {
                                        selectedSet.remove(originalIndex);
                                      }
                                    });
                                  },
                                ),
                                title: Text(b.etiqueta,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: alreadyAdded ? const TextStyle(color: AppColors.textSecondary) : null),
                                subtitle: Text(b.tipoInput, style: const TextStyle(fontSize: 11)),
                                enabled: !alreadyAdded,
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
              ElevatedButton(
                onPressed: selectedSet.isEmpty
                    ? null
                    : () => Navigator.pop(ctx, selectedSet.map((i) => _bancoInspeccion[i]).toList()),
                child: const Text('Agregar Seleccionados'),
              ),
            ],
          );
        },
      ),
    );

    searchCtrl.dispose();

    if (selected != null && selected.isNotEmpty) {
      setState(() {
        for (final b in selected) {
          _inspeccionCampos.add(_InspeccionCampoItem(
            clave: b.clave,
            etiqueta: b.etiqueta,
            tipoInput: b.tipoInput,
            opcionesJson: b.opciones,
          ));
        }
      });
    }
  }

  List<String> _parseOpcionesJson(String? json) {
    if (json == null || json.isEmpty) return [];
    try {
      return List<String>.from(jsonDecode(json) as List);
    } catch (_) {
      return [];
    }
  }

  // =============================================
  // SFV: CARGAS A RESPALDAR SECTION
  // =============================================

  Widget _buildCargasRespaldarSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showCargas = !_showCargas),
              child: Row(
                children: [
                  Icon(_showCargas ? Icons.expand_less : Icons.expand_more, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Icon(Icons.electrical_services, size: 20, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Cargas a Respaldar (${_sfvCargas.length})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis),
                  ),
                  Switch(
                    value: _sfvCargasAplican,
                    onChanged: (v) => setState(() => _sfvCargasAplican = v),
                  ),
                ],
              ),
            ),
            if (_showCargas && _sfvCargasAplican) ...[
              const Divider(),
              if (_sfvCargas.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text('No hay cargas agregadas',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ),
              ..._sfvCargas.asMap().entries.map((e) => _buildCargaItem(e.key, e.value)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => _sfvCargas.add(_SfvCargaItem())),
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar Carga'),
                  ),
                  TextButton.icon(
                    onPressed: _bancoCargas.isEmpty ? null : _addCargaFromBanco,
                    icon: const Icon(Icons.library_add),
                    label: const Text('Desde Banco'),
                  ),
                ],
              ),
            ],
            if (!_sfvCargasAplican) ...[
              const Divider(),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Text('NO APLICA', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCargaItem(int index, _SfvCargaItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primary,
              child: Text('${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                children: [
                  TextFormField(
                    controller: item.equipoController,
                    decoration: const InputDecoration(
                      labelText: 'Equipo',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: item.picoController,
                          decoration: const InputDecoration(
                            labelText: 'Pico (A)',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextFormField(
                          controller: item.nominalController,
                          decoration: const InputDecoration(
                            labelText: 'Nominal (A)',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () async {
                          final path = await _pickPhoto();
                          if (path != null) setState(() => item.fotoPath = path);
                        },
                        icon: const Icon(Icons.camera_alt, size: 18),
                        label: const Text('Foto'),
                      ),
                      if (item.fotoPath != null)
                        GestureDetector(
                          onTap: () => _previewPhoto(item.fotoPath!),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.file(File(item.fotoPath!), width: 48, height: 48, fit: BoxFit.cover),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
              onPressed: () {
                setState(() {
                  item.dispose();
                  _sfvCargas.removeAt(index);
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addCargaFromBanco() async {
    final selected = await showDialog<BancoCargaSfv>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Seleccionar del banco de cargas'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: _bancoCargas.length,
            itemBuilder: (ctx, i) {
              final c = _bancoCargas[i];
              return ListTile(
                title: Text(c.nombre),
                subtitle: c.picoDefault != null
                    ? Text('Pico: ${c.picoDefault}A - Nominal: ${c.nominalDefault ?? '-'}A')
                    : null,
                onTap: () => Navigator.pop(ctx, c),
              );
            },
          ),
        ),
      ),
    );
    if (selected != null) {
      setState(() {
        _sfvCargas.add(_SfvCargaItem(
          equipo: selected.nombre,
          pico: selected.picoDefault?.toString() ?? '',
          nominal: selected.nominalDefault?.toString() ?? '',
        ));
      });
    }
  }

  // =============================================
  // SFV: EVIDENCIAS FOTOGRAFICAS SECTION
  // =============================================

  Widget _buildEvidenciasFotograficasSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showEvidencias = !_showEvidencias),
              child: Row(
                children: [
                  Icon(_showEvidencias ? Icons.expand_less : Icons.expand_more, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Icon(Icons.photo_library, size: 20, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Evidencias Fotograficas (${_sfvEvidencias.length})',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            if (_showEvidencias) ...[
              const Divider(),
              if (_sfvEvidencias.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(
                    child: Text('No hay evidencias agregadas',
                        style: TextStyle(color: AppColors.textSecondary)),
                  ),
                ),
              ..._sfvEvidencias.asMap().entries.map((e) => _buildEvidenciaItem(e.key, e.value)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: () => setState(() => _sfvEvidencias.add(_SfvEvidenciaItem())),
                    icon: const Icon(Icons.add),
                    label: const Text('Agregar Evidencia'),
                  ),
                  TextButton.icon(
                    onPressed: _bancoEvidencias.isEmpty ? null : _addEvidenciaFromBanco,
                    icon: const Icon(Icons.library_add),
                    label: const Text('Desde Banco'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEvidenciaItem(int index, _SfvEvidenciaItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: AppColors.primary,
                  child: Text('${index + 1}',
                      style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: item.tituloController,
                    decoration: const InputDecoration(
                      labelText: 'Titulo',
                      isDense: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
                  onPressed: () {
                    setState(() {
                      item.dispose();
                      _sfvEvidencias.removeAt(index);
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: item.descripcionController,
              decoration: const InputDecoration(
                labelText: 'Descripcion / Observacion',
                isDense: true,
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _pickPhotoForEvidencia(item),
                  icon: const Icon(Icons.camera_alt, size: 18),
                  label: const Text('Adjuntar Foto'),
                ),
                if (item.fotos.isNotEmpty) ...[
                  Text('${item.fotos.length} foto(s)', style: const TextStyle(fontSize: 12)),
                  ...item.fotos.map((f) => GestureDetector(
                        onTap: () => _previewPhoto(f),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(File(f), width: 48, height: 48, fit: BoxFit.cover),
                        ),
                      )),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addEvidenciaFromBanco() async {
    final selected = await showDialog<BancoEvidenciaSfv>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Seleccionar del banco de evidencias'),
        content: SizedBox(
          width: double.maxFinite,
          height: 300,
          child: ListView.builder(
            itemCount: _bancoEvidencias.length,
            itemBuilder: (ctx, i) {
              final e = _bancoEvidencias[i];
              return ListTile(
                title: Text(e.titulo),
                subtitle: e.descripcionDefault != null ? Text(e.descripcionDefault!) : null,
                onTap: () => Navigator.pop(ctx, e),
              );
            },
          ),
        ),
      ),
    );
    if (selected != null) {
      setState(() {
        _sfvEvidencias.add(_SfvEvidenciaItem(
          titulo: selected.titulo,
          descripcion: selected.descripcionDefault ?? '',
        ));
      });
    }
  }

  Future<void> _pickPhotoForEvidencia(_SfvEvidenciaItem item) async {
    final path = await _pickPhoto();
    if (path != null) {
      setState(() => item.fotos.add(path));
    }
  }

  // =============================================
  // SFV: CONCLUSION TECNICA SECTION
  // =============================================

  Widget _buildConclusionSfvSection() {
    final factibilidades = ['FACTIBLE', 'FACTIBLE CON ADECUACIONES', 'NO FACTIBLE'];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: () => setState(() => _showConclusionSfv = !_showConclusionSfv),
              child: Row(
                children: [
                  Icon(_showConclusionSfv ? Icons.expand_less : Icons.expand_more, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Icon(Icons.fact_check, size: 20, color: AppColors.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Conclusion Tecnica',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            ),
            if (_showConclusionSfv) ...[
              const Divider(),
              DropdownButtonFormField<String>(
                initialValue: factibilidades.contains(_sfvFactibilidad) ? _sfvFactibilidad : null,
                decoration: const InputDecoration(
                  labelText: 'Factibilidad del Proyecto',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: factibilidades
                    .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                    .toList(),
                onChanged: (v) {
                  if (v != null && v != _sfvFactibilidad) setState(() => _sfvFactibilidad = v);
                },
              ),
              const SizedBox(height: 16),
              const Text('Adecuaciones Requeridas:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ..._sfvAdecuaciones.asMap().entries.map(
                    (entry) => _buildSfvListItem(entry.key, entry.value, _sfvAdecuaciones),
                  ),
              Center(
                child: TextButton.icon(
                  onPressed: () => setState(() => _sfvAdecuaciones.add(_ConclusionItem())),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar Adecuacion'),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Conclusiones / Recomendaciones Tecnicas:',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ..._sfvRecomendaciones.asMap().entries.map(
                    (entry) => _buildSfvListItem(entry.key, entry.value, _sfvRecomendaciones),
                  ),
              Center(
                child: TextButton.icon(
                  onPressed: () => setState(() => _sfvRecomendaciones.add(_ConclusionItem())),
                  icon: const Icon(Icons.add),
                  label: const Text('Agregar Conclusion'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSfvListItem(int index, _ConclusionItem item, List<_ConclusionItem> list) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.primary,
              child: Text('${index + 1}',
                  style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: TextField(
                controller: item.textoController,
                decoration: const InputDecoration(
                  hintText: 'Escriba...',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 3,
              ),
            ),
            const SizedBox(width: 4),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
              onPressed: () {
                setState(() {
                  item.dispose();
                  list.removeAt(index);
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  // =============================================
  // FIRMAS DIGITALES SECTION
  // =============================================

  Widget _buildFirmasSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.draw, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Firmas Digitales',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        )),
              ],
            ),
            const Divider(),
            Row(
              children: [
                Expanded(
                  child: _buildFirmaButton(
                    label: 'Firma del Tecnico',
                    path: _firmaTecnicoPath,
                    onCapture: () => _captureFirma(true),
                    onClear: () => setState(() => _firmaTecnicoPath = null),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildFirmaButton(
                    label: 'Firma del Cliente',
                    path: _firmaClientePath,
                    onCapture: () => _captureFirma(false),
                    onClear: () => setState(() => _firmaClientePath = null),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFirmaButton({
    required String label,
    required String? path,
    required VoidCallback onCapture,
    required VoidCallback onClear,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        const SizedBox(height: 8),
        if (path != null)
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(path), height: 80, fit: BoxFit.contain),
              ),
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  icon: const Icon(Icons.close, size: 18, color: AppColors.error),
                  onPressed: onClear,
                ),
              ),
            ],
          )
        else
          Container(
            height: 80,
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.textHint.withValues(alpha: 0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text('Sin firma', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            ),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: onCapture,
          icon: Icon(path != null ? Icons.refresh : Icons.draw, size: 18),
          label: Text(path != null ? 'Cambiar' : 'Firmar'),
        ),
      ],
    );
  }

  Future<void> _captureFirma(bool isTecnico) async {
    final path = await SignaturePadDialog.show(
      context,
      initialSignaturePath: isTecnico ? _firmaTecnicoPath : _firmaClientePath,
    );
    if (path != null) {
      setState(() {
        if (isTecnico) {
          _firmaTecnicoPath = path;
        } else {
          _firmaClientePath = path;
        }
      });
    }
  }

  // =============================================
  // TAMANO FOTOS PDF
  // =============================================

  Widget _buildFotoSizeSelector() {
    const opciones = [50, 75, 100, 150, 200];
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.photo_size_select_large, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                Text('Tamanio de Fotos en PDF',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        )),
              ],
            ),
            const Divider(),
            Row(
              children: [
                const Text('Tamanio:', style: TextStyle(fontSize: 13)),
                const SizedBox(width: 12),
                DropdownButton<int>(
                  value: opciones.contains(_porcentajeFotos) ? _porcentajeFotos : 100,
                  items: opciones.map((p) => DropdownMenuItem(
                    value: p,
                    child: Text('$p%'),
                  )).toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _porcentajeFotos = v);
                  },
                ),
                const Spacer(),
                Text('$_porcentajeFotos%', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =============================================
  // SAVE
  // =============================================

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final errors = <String>[];

    if (_selectedClienteId == null) errors.add('Seleccione un cliente');
    if (_selectedSucursalId == null) errors.add('Seleccione una sucursal / ubicacion');
    if (_tipoInforme.isEmpty) errors.add('El tipo de informe no se ha definido (seleccione un cliente)');
    if (widget.tecnicoIdGlobal == null && widget.informe?.tecnicoIdGlobal == null) {
      errors.add('No se pudo identificar al tecnico. Cierre sesion y vuelva a intentar.');
    }

    if (_isSfv) {
      if (_sfvFactibilidad.isEmpty) errors.add('Seleccione la factibilidad del proyecto');
      if (_inspeccionCampos.isEmpty) errors.add('Agregue al menos un campo de inspeccion tecnica');
    } else {
      if (_actividades.isEmpty) errors.add('Agregue al menos una actividad');
      final hasDatosEspecificos = _datosControllers.values.any((c) => c.text.trim().isNotEmpty);
      if (!hasDatosEspecificos) {
        errors.add('Complete al menos un campo de datos especificos');
      }
    }

    if (errors.isNotEmpty) {
      final msg = errors.length == 1 ? errors.first : 'Corrija lo siguiente:\n${errors.map((e) => '- $e').join('\n')}';
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), backgroundColor: AppColors.warning, duration: const Duration(seconds: 5)),
      );
      return;
    }

    setState(() => _isSaving = true);
    try {
      final repo = ref.read(informesRepositoryProvider);
      final now = DateTime.now();
      final codigo =
          'INF-${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}'
          '-${now.hour.toString().padLeft(2, '0')}${now.minute.toString().padLeft(2, '0')}'
          '-${_tipoInforme.substring(0, 3).toUpperCase()}';

      final datosJson = _buildDatosEspecificosJson();

      final informe = InformeEntity(
        id: widget.informe?.id,
        codigoInforme: widget.informe?.codigoInforme ?? codigo,
        tecnicoIdGlobal: widget.informe?.tecnicoIdGlobal ?? widget.tecnicoIdGlobal!,
        clienteId: _selectedClienteId!,
        sucursalId: _selectedSucursalId!,
        fechaVisita: _fechaVisita,
        fechaInforme: DateTime.now(),
        tipoInforme: _tipoInforme,
        tipoPlantilla: _tipoPlantilla,
        datosEspecificosJson: datosJson,
        version: (widget.informe?.version ?? 0) + 1,
        motivoRevision: _motivoController.text.trim().isEmpty
            ? null
            : _motivoController.text.trim(),
        atendidoPor: _atendidoPorController.text.trim().isEmpty
            ? null
            : _atendidoPorController.text.trim(),
      );

      int informeId;
      if (_isEditing) {
        await repo.update(informe);
        informeId = widget.informe!.id!;
      } else {
        informeId = await repo.create(informe);
      }

      await _saveActividades(repo, informeId);
      await _saveRespuestas(repo, informeId);

      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(_isEditing ? 'Informe actualizado (v${informe.version})' : 'Informe creado'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  String _buildDatosEspecificosJson() {
    final map = <String, dynamic>{};

    if (_isSfv) {
      _buildSfvJson(map);
    } else {
      _buildLevantamientoJson(map);
    }

    if (_firmaTecnicoPath != null) map['firma_tecnico_path'] = _firmaTecnicoPath;
    if (_firmaClientePath != null) map['firma_cliente_path'] = _firmaClientePath;
    if (_porcentajeFotos != 100) map['porcentaje_fotos'] = _porcentajeFotos;

    return jsonEncode(map);
  }

  void _buildLevantamientoJson(Map<String, dynamic> map) {
    for (final entry in _datosControllers.entries) {
      final val = entry.value.text.trim();
      if (val.isNotEmpty) {
        final numVal = double.tryParse(val);
        map[entry.key] = numVal ?? val;
      }
    }

    final dg = _descGeneralController.text.trim();
    if (dg.isNotEmpty) map['descripcion_general'] = dg;
    final hd = _hallazgoDescController.text.trim();
    if (hd.isNotEmpty) map['hallazgo_descripcion'] = hd;

    final hallazgosMap = <String, dynamic>{};
    for (final h in _hallazgos) {
      final descLarga = h.descLargaController.text.trim();
      if (descLarga.isNotEmpty || h.fotos.isNotEmpty) {
        hallazgosMap[h.actividadId.toString()] = {
          if (descLarga.isNotEmpty) 'descripcion_larga': descLarga,
          if (h.fotos.isNotEmpty) 'fotos': h.fotos,
        };
      }
    }
    if (hallazgosMap.isNotEmpty) map['actividad_hallazgos'] = hallazgosMap;

    final conclusionesList = _conclusiones
        .map((c) => c.textoController.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (conclusionesList.isNotEmpty) map['conclusiones'] = conclusionesList;
  }

  void _buildSfvJson(Map<String, dynamic> map) {
    final sistemaMap = <String, dynamic>{};
    for (final f in _sfvSistemaFields) {
      final val = _sfvSistemaControllers[f.key]?.text.trim() ?? '';
      if (val.isNotEmpty) sistemaMap[f.key] = val;
    }
    if (sistemaMap.isNotEmpty) map['sistema_propuesto'] = sistemaMap;

    final inspeccionList = <Map<String, dynamic>>[];
    for (final item in _inspeccionCampos) {
      final val = item.controller.text.trim();
      if (val.isNotEmpty) {
        inspeccionList.add({
          'etiqueta': item.etiqueta,
          'clave': item.clave,
          'tipo_input': item.tipoInput,
          if (item.opcionesJson != null) 'opciones_json': item.opcionesJson,
          'valor': val,
        });
      }
    }
    if (inspeccionList.isNotEmpty) map['inspeccion_tecnica'] = inspeccionList;

    map['cargas_aplica'] = _sfvCargasAplican;
    if (_sfvCargasAplican) {
      final cargasList = _sfvCargas.map((c) {
        final m = <String, dynamic>{
          'equipo': c.equipoController.text.trim(),
          'pico': c.picoController.text.trim(),
          'nominal': c.nominalController.text.trim(),
        };
        if (c.fotoPath != null) m['foto'] = c.fotoPath;
        return m;
      }).where((m) => m['equipo'].toString().isNotEmpty).toList();
      map['cargas_respaldar'] = cargasList;
    }

    final evidenciasList = _sfvEvidencias.map((e) {
      final m = <String, dynamic>{
        'titulo': e.tituloController.text.trim(),
        'descripcion': e.descripcionController.text.trim(),
      };
      if (e.fotos.isNotEmpty) m['fotos'] = e.fotos;
      return m;
    }).where((m) => m['titulo'].toString().isNotEmpty).toList();
    if (evidenciasList.isNotEmpty) map['evidencias_fotograficas'] = evidenciasList;

    if (_sfvFactibilidad.isNotEmpty) map['factibilidad'] = _sfvFactibilidad;

    final adecList = _sfvAdecuaciones
        .map((c) => c.textoController.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (adecList.isNotEmpty) map['adecuaciones'] = adecList;

    final recList = _sfvRecomendaciones
        .map((c) => c.textoController.text.trim())
        .where((t) => t.isNotEmpty)
        .toList();
    if (recList.isNotEmpty) map['recomendaciones'] = recList;
  }

  Future<void> _saveActividades(InformesRepository repo, int informeId) async {
    await repo.deleteActividadesByInforme(informeId);
    for (final a in _actividades) {
      await repo.insertActividadDetalle(
        informeId,
        a.actividadId,
        a.observacionController.text.trim(),
      );
    }
  }

  Future<void> _saveRespuestas(InformesRepository repo, int informeId) async {
    await repo.deleteRespuestasByInforme(informeId);
    for (final p in _preguntas) {
      await repo.insertPreguntaRespuesta(
        InformePreguntasRespuestasCompanion.insert(
          informeId: informeId,
          preguntaId: p.preguntaId,
          respuestaTexto: p.tipoRespuesta == 'TextoLibre'
              ? Value(p.respuestaTextoController.text.trim().isEmpty
                  ? null
                  : p.respuestaTextoController.text.trim())
              : Value(null),
          respuestaNumerica: p.tipoRespuesta == 'Numerico'
              ? Value(double.tryParse(p.respuestaNumericaController.text.trim()))
              : Value(null),
          respuestaSeleccion: p.tipoRespuesta == 'Seleccion'
              ? Value(p.respuestaSeleccion)
              : Value(null),
          isCumple: (p.tipoRespuesta == 'SiNo' || p.tipoRespuesta == 'CumpleNoCumple')
              ? Value(p.isCumple)
              : Value(null),
          evidenciaFotoPath: p.tipoRespuesta == 'FotoObligatoria'
              ? Value(p.evidenciaFotoPath)
              : Value(null),
          observacion: Value(p.observacionController.text.trim().isEmpty
              ? null
              : p.observacionController.text.trim()),
        ),
      );
    }
  }

  // =============================================
  // PHOTO PICKER HELPERS
  // =============================================

  Future<String?> _pickPhoto() async {
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Seleccionar origen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camara'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Galeria'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null) return null;

    final picker = ImagePicker();
    final xFile = await picker.pickImage(source: source, maxWidth: 1920, maxHeight: 1920, imageQuality: 85);
    if (xFile == null) return null;

    final dir = await getApplicationDocumentsDirectory();
    final fotosDir = Directory('${dir.path}/evidencias_fotos');
    if (!await fotosDir.exists()) {
      await fotosDir.create(recursive: true);
    }
    final fileName = '${DateTime.now().millisecondsSinceEpoch}_${xFile.path.split('/').last}';
    final permPath = '${fotosDir.path}/$fileName';
    await File(xFile.path).copy(permPath);
    return permPath;
  }

  Future<void> _pickPhotoForHallazgo(_HallazgoItem item) async {
    final path = await _pickPhoto();
    if (path != null) {
      setState(() => item.fotos.add(path));
    }
  }

  Future<void> _pickPhotoForPregunta(_PreguntaItem item) async {
    final path = await _pickPhoto();
    if (path != null) {
      setState(() => item.evidenciaFotoPath = path);
    }
  }

  void _previewPhoto(String path) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.file(File(path), fit: BoxFit.contain),
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cerrar')),
          ],
        ),
      ),
    );
  }

  // =============================================
  // PDF GENERATION
  // =============================================

  Future<void> _generarPDF() async {
    final repo = ref.read(informesRepositoryProvider);
    final clientesRepo = ref.read(clientesRepositoryProvider);
    final sucursalesRepo = ref.read(sucursalesRepositoryProvider);
    final authRepo = ref.read(authRepositoryProvider);

    final informe = widget.informe;
    if (informe == null || informe.id == null) return;

    try {
      setState(() => _isSaving = true);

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

      final descGeneral = datosMap['descripcion_general']?.toString() ?? _descGeneralController.text;
      final hallazgoDesc = datosMap['hallazgo_descripcion']?.toString() ?? _hallazgoDescController.text;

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
        firmaTecnicoPath: _firmaTecnicoPath,
        firmaClientePath: _firmaClientePath,
        clienteEmail: cliente.emailContacto,
        porcentajeFotos: _porcentajeFotos,
        datosEspecificos: _buildDatosEspecificosForPdf(datosMap),
        sfvCargas: informe.tipoPlantilla == 'InspeccionSFV'
            ? _buildSfvCargasForPdf(datosMap)
            : const [],
        sfvEvidencias: informe.tipoPlantilla == 'InspeccionSFV'
            ? _buildSfvEvidenciasForPdf(datosMap)
            : const [],
        sfvAdecuaciones: informe.tipoPlantilla == 'InspeccionSFV'
            ? _buildSfvListForPdf(datosMap, 'adecuaciones')
            : const [],
        sfvRecomendaciones: informe.tipoPlantilla == 'InspeccionSFV'
            ? _buildSfvListForPdf(datosMap, 'recomendaciones')
            : const [],
        sfvFactibilidad: informe.tipoPlantilla == 'InspeccionSFV'
            ? datosMap['factibilidad']?.toString() ?? ''
            : '',
        sfvInspeccionCampos: informe.tipoPlantilla == 'InspeccionSFV'
            ? _buildSfvInspeccionCamposForPdf(datosMap)
            : const [],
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
      if (mounted) setState(() => _isSaving = false);
    }
  }

  List<PdfSfvCarga> _buildSfvCargasForPdf(Map<String, dynamic> datosMap) {
    final cargasList = datosMap['cargas_respaldar'] as List<dynamic>?;
    if (cargasList == null) return [];
    return cargasList.map((c) {
      final m = c as Map<String, dynamic>;
      return PdfSfvCarga(
        equipo: m['equipo']?.toString() ?? '',
        pico: m['pico']?.toString() ?? '',
        nominal: m['nominal']?.toString() ?? '',
        fotoPath: m['foto']?.toString(),
      );
    }).toList();
  }

  List<PdfSfvEvidencia> _buildSfvEvidenciasForPdf(Map<String, dynamic> datosMap) {
    final evList = datosMap['evidencias_fotograficas'] as List<dynamic>?;
    if (evList == null) return [];
    return evList.map((e) {
      final m = e as Map<String, dynamic>;
      return PdfSfvEvidencia(
        titulo: m['titulo']?.toString() ?? '',
        descripcion: m['descripcion']?.toString() ?? '',
        fotos: m['fotos'] != null ? List<String>.from(m['fotos'] as List) : const [],
      );
    }).toList();
  }

  List<PdfSfvInspeccionCampo> _buildSfvInspeccionCamposForPdf(Map<String, dynamic> datosMap) {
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
      final etiquetaLookup = <String, String>{
        for (final b in _bancoInspeccion) b.clave: b.etiqueta,
      };
      return inspeccion.entries
          .where((e) => e.value.toString().trim().isNotEmpty)
          .map((e) => PdfSfvInspeccionCampo(
            etiqueta: etiquetaLookup[e.key] ?? e.key,
            valor: e.value.toString(),
          ))
          .toList();
    }

    return [];
  }

  List<String> _buildSfvListForPdf(Map<String, dynamic> datosMap, String key) {
    final list = datosMap[key] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => e.toString()).where((t) => t.isNotEmpty).toList();
  }

  static const _levantamientoSystemKeys = {
    'descripcion_general', 'hallazgo_descripcion', 'actividad_hallazgos',
    'conclusiones', 'firma_tecnico_path', 'firma_cliente_path', 'porcentaje_fotos',
  };
  static const _sfvSystemKeys = {
    'sistema_propuesto', 'inspeccion_tecnica', 'cargas_aplica', 'cargas_respaldar',
    'evidencias_fotograficas', 'factibilidad', 'adecuaciones', 'recomendaciones',
    'firma_tecnico_path', 'firma_cliente_path', 'porcentaje_fotos',
  };

  bool _isSystemKey(String key) {
    return _isSfv ? _sfvSystemKeys.contains(key) : _levantamientoSystemKeys.contains(key);
  }

  List<MapEntry<String, String>> _buildDatosEspecificosForPdf(Map<String, dynamic> datosMap) {
    final fields = _getDatosFields(_tipoInforme);
    final labelMap = <String, String>{for (final f in fields) f.key: f.value};
    final result = <MapEntry<String, String>>[];
    for (final entry in datosMap.entries) {
      if (_isSystemKey(entry.key)) continue;
      final label = labelMap[entry.key] ?? entry.key;
      final val = entry.value?.toString().trim() ?? '';
      if (val.isNotEmpty) result.add(MapEntry(label, val));
    }
    return result;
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

      final docDir = await getApplicationDocumentsDirectory();
      final file = File(filePath);
      final newPath = '${docDir.path}/${file.uri.pathSegments.last}';
      await file.copy(newPath);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('PDF guardado en: $newPath'), backgroundColor: AppColors.success),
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

  Future<void> _sendPdfEmail(String filePath, String clienteEmail) async {
    try {
      final emailService = ref.read(emailServiceProvider);
      final ok = await emailService.sendViaShare(
        filePath,
        clienteEmail,
        clienteNombre: '', 
        codigoInforme: widget.informe?.codigoInforme,
      );
      if (ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Abriendo cliente de correo...'), backgroundColor: AppColors.info),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al enviar email: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _openPdf(String filePath) async {
    try {
      await SharePlus.instance.share(
        ShareParams(files: [XFile(filePath)], text: 'Informe Tecnico'),
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Use "Compartir" para abrir el PDF'), backgroundColor: AppColors.warning),
        );
      }
    }
  }
}
