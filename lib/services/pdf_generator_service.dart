import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_constants.dart';
import '../core/utils/formatters.dart';
import '../domain/entities/entities.dart';

class PdfGeneratorService {
  PdfGeneratorService._();

  static Future<String> generateInformePdf({
    required InformeEntity informe,
    required ClienteEntity cliente,
    required SucursalEntity sucursal,
    required UsuarioEntity tecnico,
    EmpresaConfigEntity? empresa,
    List<PdfActividad> actividades = const [],
    List<PdfRespuesta> respuestas = const [],
    String descripcionGeneral = '',
    String hallazgoDescripcion = '',
    List<PdfHallazgo> hallazgos = const [],
    List<String> conclusiones = const [],
    String? firmaTecnicoPath,
    String? firmaClientePath,
    String? clienteEmail,
    int porcentajeFotos = 100,
    List<PdfSfvCarga> sfvCargas = const [],
    List<PdfSfvEvidencia> sfvEvidencias = const [],
    List<String> sfvAdecuaciones = const [],
    List<String> sfvRecomendaciones = const [],
    String sfvFactibilidad = '',
    List<PdfSfvInspeccionCampo> sfvInspeccionCampos = const [],
    List<MapEntry<String, String>> datosEspecificos = const [],
  }) async {
    final fotoSize = (60 * porcentajeFotos / 100).clamp(20, 200).toDouble();
    final pdf = pw.Document();

    final primaryColor = _parseColor(empresa?.colorPrimario) ??
        PdfColor.fromInt(AppColors.primary.toARGB32());
    final darkColor = empresa?.textoSuave == true
        ? const PdfColor(0.2, 0.2, 0.25)
        : PdfColor.fromInt(AppColors.textPrimary.toARGB32());
    final lightColor = _parseColor(empresa?.colorSecundario) ??
        PdfColor.fromInt(AppColors.surfaceVariant.toARGB32());

    Uint8List? logoBytes;
    if (empresa?.logoLocalPath != null && empresa!.logoLocalPath!.isNotEmpty) {
      logoBytes = await _readImageResized(empresa.logoLocalPath!, maxSize: 200);
    }

    Uint8List? footerImgBytes;
    if (empresa?.footerActivo == true &&
        empresa?.footerImagenPath != null &&
        empresa!.footerImagenPath!.isNotEmpty) {
      footerImgBytes = await _readImageResized(empresa.footerImagenPath!, maxSize: 600);
    }

    final isSfv = informe.tipoPlantilla == 'InspeccionSFV';

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(AppConstants.pdfMargin),
        header: (ctx) => _buildHeader(informe, empresa, primaryColor, logoBytes),
        footer: (ctx) => _buildFooter(ctx, informe),
        build: (ctx) => isSfv
            ? _buildSfvContent(
                informe: informe,
                cliente: cliente,
                sucursal: sucursal,
                tecnico: tecnico,
                darkColor: darkColor,
                lightColor: lightColor,
                primaryColor: primaryColor,
                fotoSize: fotoSize,
                cargas: sfvCargas,
                evidencias: sfvEvidencias,
                adecuaciones: sfvAdecuaciones,
                recomendaciones: sfvRecomendaciones,
                factibilidad: sfvFactibilidad,
                inspeccionCampos: sfvInspeccionCampos,
                firmaTecnicoPath: firmaTecnicoPath,
                firmaClientePath: firmaClientePath,
                tecnicoNombre: tecnico.nombre,
                atendidoPor: informe.atendidoPor,
                empresa: empresa,
                footerImgBytes: footerImgBytes,
              )
            : _buildLevantamientoContent(
                informe: informe,
                cliente: cliente,
                sucursal: sucursal,
                tecnico: tecnico,
                darkColor: darkColor,
                lightColor: lightColor,
                primaryColor: primaryColor,
                fotoSize: fotoSize,
                actividades: actividades,
                respuestas: respuestas,
                descripcionGeneral: descripcionGeneral,
                hallazgoDescripcion: hallazgoDescripcion,
                hallazgos: hallazgos,
                conclusiones: conclusiones,
                datosEspecificos: datosEspecificos,
                firmaTecnicoPath: firmaTecnicoPath,
                firmaClientePath: firmaClientePath,
                tecnicoNombre: tecnico.nombre,
                atendidoPor: informe.atendidoPor,
                empresa: empresa,
                footerImgBytes: footerImgBytes,
              ),
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final pdfDir = Directory(p.join(dir.path, AppConstants.pdfDir));
    if (!await pdfDir.exists()) {
      await pdfDir.create(recursive: true);
    }
    final fileName = '${informe.codigoInforme}_v${informe.version}.pdf';
    final filePath = p.join(pdfDir.path, fileName);
    final file = File(filePath);
    await file.writeAsBytes(await pdf.save());

    return filePath;
  }

  // =============================================
  // LEVANTAMIENTO CONTENT (existing flow)
  // =============================================

  static List<pw.Widget> _buildLevantamientoContent({
    required InformeEntity informe,
    required ClienteEntity cliente,
    required SucursalEntity sucursal,
    required UsuarioEntity tecnico,
    required PdfColor darkColor,
    required PdfColor lightColor,
    required PdfColor primaryColor,
    required double fotoSize,
    required List<PdfActividad> actividades,
    required List<PdfRespuesta> respuestas,
    required String descripcionGeneral,
    required String hallazgoDescripcion,
    required List<PdfHallazgo> hallazgos,
    required List<String> conclusiones,
    required List<MapEntry<String, String>> datosEspecificos,
    String? firmaTecnicoPath,
    String? firmaClientePath,
    String? tecnicoNombre,
    String? atendidoPor,
    EmpresaConfigEntity? empresa,
    Uint8List? footerImgBytes,
  }) =>
      [
        _buildVersionBanner(informe, primaryColor),
        pw.SizedBox(height: 16),

        // ===== SECCION 1: ENCABEZADO =====
        _buildSectionTitle('1. Encabezado del Informe', primaryColor),
        pw.SizedBox(height: 8),
        _buildEncabezadoSection(informe, cliente, sucursal, tecnico, darkColor, lightColor),
        pw.SizedBox(height: 20),

        // ===== SECCION 2: DESCRIPCION DE ACTIVIDAD =====
        _buildSectionTitle('2. Descripcion de Actividad', primaryColor),
        pw.SizedBox(height: 8),
        if (descripcionGeneral.isNotEmpty)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Text('Descripcion General: $descripcionGeneral',
                style: const pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
          ),
        if (actividades.isNotEmpty) ...[
          _buildActividadesTable(actividades, darkColor),
          pw.SizedBox(height: 8),
        ],
        if (respuestas.isNotEmpty) ...[
          pw.SizedBox(height: 12),
          _buildRespuestasTable(respuestas, darkColor),
        ],
        pw.SizedBox(height: 20),

        // ===== SECCION 3: HALLAZGOS Y OBSERVACIONES =====
        _buildSectionTitle('3. Hallazgos y Observaciones', primaryColor),
        pw.SizedBox(height: 8),
        if (hallazgoDescripcion.isNotEmpty)
          pw.Padding(
            padding: const pw.EdgeInsets.only(bottom: 8),
            child: pw.Text('Resumen: $hallazgoDescripcion',
                style: const pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
          ),
        if (hallazgos.isNotEmpty) ...[
          ...hallazgos.asMap().entries.map((entry) {
            final i = entry.key;
            final h = entry.value;
            final letra = String.fromCharCode(97 + i);
            return _buildHallazgoItem(letra, h, fotoSize);
          }),
          pw.SizedBox(height: 12),
        ],
        pw.SizedBox(height: 20),

        // ===== SECCION 4: CONCLUSIONES Y RECOMENDACIONES =====
        if (conclusiones.isNotEmpty) ...[
          _buildSectionTitle('4. Conclusiones y Recomendaciones', primaryColor),
          pw.SizedBox(height: 8),
          ...conclusiones.asMap().entries.map((entry) {
            final i = entry.key + 1;
            final texto = entry.value;
            return pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 6, left: 8),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: 20,
                    height: 20,
                    decoration: pw.BoxDecoration(
                      color: primaryColor,
                      shape: pw.BoxShape.circle,
                    ),
                    child: pw.Center(
                      child: pw.Text('$i',
                          style: pw.TextStyle(fontSize: 9, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
                    ),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Expanded(
                    child: pw.Text(texto, style: const pw.TextStyle(fontSize: 9)),
                  ),
                ],
              ),
            );
          }),
          pw.SizedBox(height: 12),
        ],
        pw.SizedBox(height: 20),

        // ===== SECCION 5: DATOS ESPECIFICOS =====
        if (datosEspecificos.isNotEmpty) ...[
          _buildSectionTitle('5. Datos Especificos', primaryColor),
          pw.SizedBox(height: 8),
          _buildDatosEspecificosTable(datosEspecificos, darkColor),
          pw.SizedBox(height: 12),
        ],
        pw.SizedBox(height: 40),
        _buildFirmasSection(firmaTecnicoPath: firmaTecnicoPath, firmaClientePath: firmaClientePath, tecnicoNombre: tecnicoNombre, atendidoPor: atendidoPor),
        _buildPublicidadSection(empresa, footerImgBytes),
      ];

  // =============================================
  // INSPECCION SFV CONTENT (new flow)
  // =============================================

  static List<pw.Widget> _buildSfvContent({
    required InformeEntity informe,
    required ClienteEntity cliente,
    required SucursalEntity sucursal,
    required UsuarioEntity tecnico,
    required PdfColor darkColor,
    required PdfColor lightColor,
    required PdfColor primaryColor,
    required double fotoSize,
    required List<PdfSfvCarga> cargas,
    required List<PdfSfvEvidencia> evidencias,
    required List<String> adecuaciones,
    required List<String> recomendaciones,
    required String factibilidad,
    required List<PdfSfvInspeccionCampo> inspeccionCampos,
    String? firmaTecnicoPath,
    String? firmaClientePath,
    String? tecnicoNombre,
    String? atendidoPor,
    EmpresaConfigEntity? empresa,
    Uint8List? footerImgBytes,
  }) {
    final datosMap = <String, dynamic>{};
    try {
      final json = informe.datosEspecificosJson;
      if (json.isNotEmpty && json != '{}') datosMap.addAll(_decodeJson(json));
    } catch (_) {}

    final sistemaPropuesto = datosMap['sistema_propuesto'] as Map<String, dynamic>? ?? {};
    final cargasAplican = datosMap['cargas_aplica'] == true;

    return [
      _buildVersionBanner(informe, primaryColor),
      pw.SizedBox(height: 16),

      // ===== SECCION 1: DATOS GENERALES =====
      _buildSectionTitle('1. Datos Generales', primaryColor),
      pw.SizedBox(height: 8),
      _buildEncabezadoSection(informe, cliente, sucursal, tecnico, darkColor, lightColor),
      pw.SizedBox(height: 20),

      // ===== SECCION 2: SISTEMA PROPUESTO =====
      if (sistemaPropuesto.values.any((v) => v?.toString().trim().isNotEmpty == true)) ...[
        _buildSectionTitle('2. Sistema Propuesto', primaryColor),
        pw.SizedBox(height: 8),
        _buildSistemaPropuestoTable(sistemaPropuesto, darkColor),
        pw.SizedBox(height: 20),
      ],

      // ===== SECCION 3: INSPECCION TECNICA =====
      if (inspeccionCampos.isNotEmpty) ...[
        _buildSectionTitle('3. Inspeccion Tecnica', primaryColor),
        pw.SizedBox(height: 8),
        _buildInspeccionTecnicaTable(inspeccionCampos, darkColor),
        pw.SizedBox(height: 20),
      ],

      // ===== SECCION 4: CARGAS A RESPALDAR =====
      _buildSectionTitle('4. Mediciones de Carga', primaryColor),
      pw.SizedBox(height: 8),
      if (cargasAplican && cargas.isNotEmpty)
        _buildCargasTable(cargas, darkColor, fotoSize)
      else
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 8),
          child: pw.Text('NO APLICA', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: darkColor)),
        ),
      pw.SizedBox(height: 20),

      // ===== SECCION 5: EVIDENCIAS FOTOGRAFICAS =====
      if (evidencias.isNotEmpty) ...[
        _buildSectionTitle('5. Evidencias Fotograficas', primaryColor),
        pw.SizedBox(height: 8),
        ...evidencias.map((e) => _buildEvidenciaItem(e, fotoSize)),
        pw.SizedBox(height: 20),
      ],

      // ===== SECCION 6: CONCLUSION TECNICA =====
      _buildSectionTitle('6. Conclusion Tecnica', primaryColor),
      pw.SizedBox(height: 8),
      if (factibilidad.isNotEmpty)
        pw.Padding(
          padding: const pw.EdgeInsets.only(bottom: 8),
          child: pw.Container(
            padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: pw.BoxDecoration(
              color: factibilidad.contains('NO') ? PdfColors.red200 : PdfColors.green200,
              borderRadius: pw.BorderRadius.circular(4),
            ),
            child: pw.Text('Factibilidad del Proyecto: $factibilidad',
                style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
          ),
        ),
      if (adecuaciones.isNotEmpty) ...[
        pw.SizedBox(height: 8),
        pw.Text('Adecuaciones Requeridas:',
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: darkColor)),
        pw.SizedBox(height: 4),
        ...adecuaciones.asMap().entries.map((entry) => _buildNumberedItem(entry.key + 1, entry.value, primaryColor)),
      ],
      if (recomendaciones.isNotEmpty) ...[
        pw.SizedBox(height: 8),
        pw.Text('Conclusiones / Recomendaciones Tecnicas:',
            style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: darkColor)),
        pw.SizedBox(height: 4),
        ...recomendaciones.asMap().entries.map((entry) => _buildNumberedItem(entry.key + 1, entry.value, primaryColor)),
      ],
      pw.SizedBox(height: 40),
      _buildFirmasSection(firmaTecnicoPath: firmaTecnicoPath, firmaClientePath: firmaClientePath, tecnicoNombre: tecnicoNombre, atendidoPor: atendidoPor),
      _buildPublicidadSection(empresa, footerImgBytes),
    ];
  }

  static Map<String, dynamic> _decodeJson(String json) {
    return _decodeJsonImpl(json);
  }

  static Map<String, dynamic> _decodeJsonImpl(String json) {
    final decoded = jsonDecode(json);
    if (decoded is Map<String, dynamic>) return decoded;
    return {};
  }

  static pw.Widget _buildSistemaPropuestoTable(Map<String, dynamic> data, PdfColor darkColor) {
    final allFields = [
      MapEntry('tipo_sistema', 'TIPO DE SISTEMA'),
      MapEntry('capacidad_sistema', 'CAPACIDAD DE SISTEMA'),
      MapEntry('no_baterias', 'NO. DE BATERIAS'),
      MapEntry('potencia_paneles', 'POTENCIA DE PANELES'),
      MapEntry('no_paneles', 'NO. DE PANELES'),
    ];
    final rows = allFields
        .where((f) => data[f.key]?.toString().trim().isNotEmpty == true)
        .map((f) => [f.value, data[f.key].toString()])
        .toList();
    if (rows.isEmpty) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 8),
        child: pw.Text('Sin datos de sistema propuesto', style: pw.TextStyle(fontSize: 9, color: PdfColors.grey600)),
      );
    }
    return pw.TableHelper.fromTextArray(
      headers: ['Campo', 'Informacion'],
      data: rows,
      headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      headerDecoration: pw.BoxDecoration(color: darkColor),
      cellStyle: const pw.TextStyle(fontSize: 9),
      cellPadding: const pw.EdgeInsets.all(6),
      columnWidths: {0: const pw.FlexColumnWidth(1), 1: const pw.FlexColumnWidth(1)},
    );
  }

  static pw.Widget _buildInspeccionTecnicaTable(List<PdfSfvInspeccionCampo> campos, PdfColor darkColor) {
    if (campos.isEmpty) {
      return pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 8),
        child: pw.Text('Sin datos de inspeccion', style: pw.TextStyle(fontSize: 9, color: PdfColors.grey600)),
      );
    }
    final rows = campos.map((c) => [c.etiqueta, c.valor]).toList();
    return pw.TableHelper.fromTextArray(
      headers: ['Campo', 'Informacion'],
      data: rows,
      headerStyle: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
      headerDecoration: pw.BoxDecoration(color: darkColor),
      cellStyle: const pw.TextStyle(fontSize: 8),
      cellPadding: const pw.EdgeInsets.all(4),
      columnWidths: {0: const pw.FlexColumnWidth(2), 1: const pw.FlexColumnWidth(1.5)},
    );
  }

  static pw.Widget _buildCargasTable(List<PdfSfvCarga> cargas, PdfColor darkColor, double fotoSize) {
    final rows = cargas.asMap().entries.map((e) {
      final c = e.value;
      return ['${e.key + 1}', c.equipo, c.pico, c.nominal];
    }).toList();
    return pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
      pw.TableHelper.fromTextArray(
        headers: ['#', 'Cargas', 'Arranque (A)', 'Nominal (A)'],
        data: rows,
        headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        headerDecoration: pw.BoxDecoration(color: darkColor),
        cellStyle: const pw.TextStyle(fontSize: 8),
        cellPadding: const pw.EdgeInsets.all(4),
        columnWidths: {
          0: const pw.FixedColumnWidth(25),
          1: const pw.FlexColumnWidth(3),
          2: const pw.FlexColumnWidth(1.5),
          3: const pw.FlexColumnWidth(1.5),
        },
      ),
      ...cargas.asMap().entries.where((e) => e.value.fotoPath != null).map((e) {
        final c = e.value;
        return pw.Padding(
          padding: const pw.EdgeInsets.only(top: 4, bottom: 8, left: 8),
          child: pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.SizedBox(width: 25, child: pw.Text('${e.key + 1}.', style: const pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold))),
              pw.Text('${c.equipo}: ', style: const pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold)),
              _buildFotoWidget(c.fotoPath!, fotoSize),
            ],
          ),
        );
      }),
    ]);
  }

  static pw.Widget _buildEvidenciaItem(PdfSfvEvidencia evidencia, double fotoSize) {
    return pw.Container(
      margin: const pw.EdgeInsets.only(bottom: 12),
      padding: const pw.EdgeInsets.all(8),
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(evidencia.titulo,
              style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: PdfColors.blue700)),
          if (evidencia.descripcion.isNotEmpty) ...[
            pw.SizedBox(height: 4),
            pw.Text('Descripcion / Observacion: ${evidencia.descripcion}',
                style: const pw.TextStyle(fontSize: 9)),
          ],
          if (evidencia.fotos.isNotEmpty) ...[
            pw.SizedBox(height: 6),
            pw.Wrap(
              spacing: 4,
              runSpacing: 4,
              children: evidencia.fotos.map((f) => _buildFotoWidget(f, fotoSize)).toList(),
            ),
          ],
        ],
      ),
    );
  }

  static pw.Widget _buildFotoWidget(String path, double fotoSize) {
    try {
      final bytes = _readImageResizedSync(path, maxSize: 300);
      if (bytes != null) {
        final img = pw.MemoryImage(bytes);
        return pw.Container(
          width: fotoSize,
          height: fotoSize,
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey400),
            borderRadius: pw.BorderRadius.circular(4),
          ),
          child: pw.ClipRRect(
            child: pw.Image(img, fit: pw.BoxFit.cover),
          ),
        );
      }
    } catch (e) {
      debugPrint('[PDF] Error al cargar foto widget $path: $e');
    }
    return pw.Container(
      width: fotoSize,
      height: fotoSize,
      decoration: pw.BoxDecoration(
        color: PdfColors.grey200,
        borderRadius: pw.BorderRadius.circular(4),
      ),
      child: pw.Center(
        child: pw.Text('foto', style: const pw.TextStyle(fontSize: 7, color: PdfColors.grey600)),
      ),
    );
  }

  static pw.Widget _buildNumberedItem(int num, String texto, PdfColor color) =>
      pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 6, left: 8),
        child: pw.Row(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Container(
              width: 20,
              height: 20,
              decoration: pw.BoxDecoration(
                color: color,
                shape: pw.BoxShape.circle,
              ),
              child: pw.Center(
                child: pw.Text('$num',
                    style: pw.TextStyle(fontSize: 9, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
              ),
            ),
            pw.SizedBox(width: 8),
            pw.Expanded(
              child: pw.Text(texto, style: const pw.TextStyle(fontSize: 9)),
            ),
          ],
        ),
      );

  static PdfColor? _parseColor(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    try {
      final cleaned = hex.replaceFirst('#', '');
      final intVal = int.parse(cleaned, radix: 16);
      return PdfColor.fromInt(intVal);
    } catch (_) {
      return null;
    }
  }

  static Future<Uint8List?> _readImageResized(String path, {int maxSize = 600}) async {
    try {
      final file = File(path);
      if (!await file.exists()) return null;
      final bytes = await file.readAsBytes();
      final codec = await ui.instantiateImageCodec(bytes, targetWidth: maxSize, targetHeight: maxSize);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      return byteData?.buffer.asUint8List();
    } catch (_) {
      return null;
    }
  }

  static Uint8List? _readImageResizedSync(String path, {int maxSize = 600}) {
    try {
      final file = File(path);
      if (!file.existsSync()) return null;
      return file.readAsBytesSync();
    } catch (e) {
      debugPrint('[PDF] Error al leer imagen $path: $e');
      return null;
    }
  }

  static pw.Widget _buildHeader(InformeEntity informe, EmpresaConfigEntity? empresa, PdfColor primaryColor, Uint8List? logoBytes) {
    return pw.Container(
      padding: const pw.EdgeInsets.only(bottom: 8),
      decoration: pw.BoxDecoration(
        border: pw.Border(bottom: pw.BorderSide(color: primaryColor, width: 2)),
      ),
      child: pw.Stack(
        alignment: pw.Alignment.center,
        children: [
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Expanded(
                child: pw.Text(empresa?.razonSocial ?? AppConstants.appName,
                    style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold, color: primaryColor)),
              ),
              pw.Expanded(
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.end,
                  children: [
                    pw.Text('INFORME TECNICO',
                        style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold, color: primaryColor)),
                    pw.Text(informe.codigoInforme, style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
                  ],
                ),
              ),
            ],
          ),
          if (logoBytes != null)
            pw.Container(
              width: 60,
              height: 40,
              child: pw.Image(pw.MemoryImage(logoBytes), fit: pw.BoxFit.contain),
            ),
        ],
      ),
    );
  }

  static pw.Widget _buildVersionBanner(InformeEntity informe, PdfColor color) => pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: pw.BoxDecoration(color: color, borderRadius: pw.BorderRadius.circular(4)),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text('Version: ${informe.version}',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
            pw.Text('Tipo: ${informe.tipoInforme}', style: pw.TextStyle(fontSize: 10, color: PdfColors.white)),
            pw.Text('Fecha: ${FormatUtils.formatDateTime(informe.fechaInforme)}',
                style: pw.TextStyle(fontSize: 10, color: PdfColors.white)),
          ],
        ),
      );

  static pw.Widget _buildEncabezadoSection(InformeEntity informe, ClienteEntity cliente, SucursalEntity sucursal, UsuarioEntity tecnico, PdfColor darkColor, PdfColor lightColor) =>
      pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(color: lightColor, borderRadius: pw.BorderRadius.circular(6)),
        child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
          pw.Text('DATOS GENERALES', style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold, color: darkColor)),
          pw.SizedBox(height: 8),
          pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Expanded(
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  _colHeader('CLIENTE', darkColor),
                  pw.SizedBox(height: 5),
                  _encabezadoVal(cliente.nombreCliente),
                  _encabezadoVal('${cliente.tipoDocumento}: ${cliente.numeroDocumento}'),
                  _encabezadoVal(sucursal.direccion),
                  if (cliente.telefonoContacto != null && cliente.telefonoContacto!.isNotEmpty)
                    _encabezadoItem('Tel.:', cliente.telefonoContacto!),
                  if (cliente.emailContacto != null && cliente.emailContacto!.isNotEmpty)
                    _encabezadoItem('Email:', cliente.emailContacto!),
                ]),
              ),
              pw.Container(width: 1, color: darkColor, margin: const pw.EdgeInsets.symmetric(horizontal: 8)),
              pw.Expanded(
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  _colHeader('TECNICO', darkColor),
                  pw.SizedBox(height: 5),
                  _encabezadoVal(tecnico.nombre),
                  if (tecnico.telefono != null && tecnico.telefono!.isNotEmpty)
                    _encabezadoItem('Tel.:', tecnico.telefono!),
                  if (tecnico.email != null && tecnico.email!.isNotEmpty)
                    _encabezadoItem('Email:', tecnico.email!),
                ]),
              ),
              pw.Container(width: 1, color: darkColor, margin: const pw.EdgeInsets.symmetric(horizontal: 8)),
              pw.Expanded(
                child: pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
                  _colHeader('INFORME', darkColor),
                  pw.SizedBox(height: 5),
                  _encabezadoVal(informe.tipoInforme),
                  _encabezadoVal(FormatUtils.formatDate(informe.fechaVisita)),
                  _encabezadoVal(FormatUtils.formatDate(informe.fechaInforme)),
                  if (informe.motivoRevision != null && informe.motivoRevision!.isNotEmpty)
                    _encabezadoItem('Motivo:', informe.motivoRevision!),
                  if (informe.atendidoPor != null && informe.atendidoPor!.isNotEmpty)
                    _encabezadoItem('Atendio:', informe.atendidoPor!),
                ]),
              ),
            ],
          ),
        ]),
      );

  static pw.Widget _colHeader(String title, PdfColor color) => pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: pw.BoxDecoration(color: color, borderRadius: pw.BorderRadius.circular(3)),
        child: pw.Text(title, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
      );

  static pw.Widget _encabezadoItem(String label, String value) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 5),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(label, style: pw.TextStyle(fontSize: 8, fontWeight: pw.FontWeight.bold, color: PdfColors.grey700)),
            pw.SizedBox(height: 1),
            pw.Text(value, style: const pw.TextStyle(fontSize: 10)),
          ],
        ),
      );

  static pw.Widget _encabezadoVal(String value) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 4),
        child: pw.Text(value, style: const pw.TextStyle(fontSize: 10)),
      );

  static pw.Widget _buildDatosEspecificosTable(List<MapEntry<String, String>> datos, PdfColor darkColor) =>
      pw.TableHelper.fromTextArray(
        headers: ['Parametro', 'Valor / Descripcion'],
        data: datos.map((e) => [e.key, e.value]).toList(),
        headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        headerDecoration: pw.BoxDecoration(color: darkColor),
        cellStyle: const pw.TextStyle(fontSize: 9),
        cellPadding: const pw.EdgeInsets.all(5),
        columnWidths: {0: const pw.FlexColumnWidth(2), 1: const pw.FlexColumnWidth(3)},
      );

  static pw.Widget _buildSectionTitle(String title, PdfColor color) => pw.Container(
        padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: pw.BoxDecoration(color: color, borderRadius: pw.BorderRadius.circular(4)),
        child: pw.Text(title, style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold, color: PdfColors.white)),
      );

  static pw.Widget _buildActividadesTable(List<PdfActividad> actividades, PdfColor darkColor) =>
      pw.TableHelper.fromTextArray(
        headers: ['#', 'Actividad', 'Observacion'],
        data: actividades.asMap().entries.map((e) => ['${e.key + 1}', e.value.actividad, e.value.observacion]).toList(),
        headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        headerDecoration: pw.BoxDecoration(color: darkColor),
        cellStyle: const pw.TextStyle(fontSize: 8),
        cellPadding: const pw.EdgeInsets.all(4),
        columnWidths: {0: const pw.FixedColumnWidth(30), 1: const pw.FlexColumnWidth(2), 2: const pw.FlexColumnWidth(3)},
      );

  static pw.Widget _buildRespuestasTable(List<PdfRespuesta> respuestas, PdfColor darkColor) =>
      pw.TableHelper.fromTextArray(
        headers: ['#', 'Pregunta', 'Respuesta', 'Cumple', 'Observacion'],
        data: respuestas.asMap().entries.map((e) {
          final r = e.value;
          final cumple = r.isCumple == true ? 'Si' : r.isCumple == false ? 'No' : 'N/A';
          return ['${e.key + 1}', r.pregunta ?? 'N/A', r.respuesta ?? 'N/A', cumple, r.observacion ?? ''];
        }).toList(),
        headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold, color: PdfColors.white),
        headerDecoration: pw.BoxDecoration(color: darkColor),
        cellStyle: const pw.TextStyle(fontSize: 8),
        cellPadding: const pw.EdgeInsets.all(4),
        columnWidths: {
          0: const pw.FixedColumnWidth(25),
          1: const pw.FlexColumnWidth(3),
          2: const pw.FlexColumnWidth(2),
          3: const pw.FixedColumnWidth(40),
          4: const pw.FlexColumnWidth(2),
        },
      );

  static pw.Widget _buildHallazgoItem(String letra, PdfHallazgo hallazgo, [double fotoSize = 60]) => pw.Container(
        margin: const pw.EdgeInsets.only(bottom: 8),
        padding: const pw.EdgeInsets.all(8),
        decoration: pw.BoxDecoration(
          border: pw.Border.all(color: PdfColors.grey300),
          borderRadius: pw.BorderRadius.circular(4),
        ),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Row(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Container(
                  width: 22,
                  height: 22,
                  decoration: pw.BoxDecoration(
                    color: PdfColors.blue700,
                    shape: pw.BoxShape.circle,
                  ),
                  child: pw.Center(
                    child: pw.Text(letra.toUpperCase(),
                        style: pw.TextStyle(fontSize: 10, color: PdfColors.white, fontWeight: pw.FontWeight.bold)),
                  ),
                ),
                pw.SizedBox(width: 8),
                pw.Expanded(
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(hallazgo.actividad,
                          style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
                      pw.SizedBox(height: 2),
                      if (hallazgo.observacion.isNotEmpty)
                        pw.Text('Obs: ${hallazgo.observacion}',
                            style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
                      if (hallazgo.descripcionLarga.isNotEmpty) ...[
                        pw.SizedBox(height: 4),
                        pw.Text(hallazgo.descripcionLarga, style: const pw.TextStyle(fontSize: 9)),
                      ],
                      if (hallazgo.fotos.isNotEmpty) ...[
                        pw.SizedBox(height: 6),
                        pw.Wrap(
                          spacing: 4,
                          runSpacing: 4,
                          children: hallazgo.fotos.map((f) {
                            try {
                              final bytes = _readImageResizedSync(f, maxSize: 300);
                              if (bytes != null) {
                                final img = pw.MemoryImage(bytes);
                                return pw.Container(
                                  width: fotoSize,
                                  height: fotoSize,
                                  decoration: pw.BoxDecoration(
                                    border: pw.Border.all(color: PdfColors.grey400),
                                    borderRadius: pw.BorderRadius.circular(4),
                                  ),
                                  child: pw.ClipRRect(
                                    child: pw.Image(img, fit: pw.BoxFit.cover),
                                  ),
                                );
                              }
    } catch (e) {
      debugPrint('[PDF] Error al procesar foto $f: $e');
    }
                            return pw.Container(
                              width: fotoSize,
                              height: fotoSize,
                              decoration: pw.BoxDecoration(
                                color: PdfColors.grey200,
                                borderRadius: pw.BorderRadius.circular(4),
                              ),
                              child: pw.Center(
                                child: pw.Text('foto', style: const pw.TextStyle(fontSize: 7, color: PdfColors.grey600)),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      );

  static pw.Widget _buildFirmasSection({
    String? firmaTecnicoPath,
    String? firmaClientePath,
    String? tecnicoNombre,
    String? atendidoPor,
  }) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceAround,
      children: [
        _buildFirmaBox(
          'Firma Tecnico',
          firmaTecnicoPath,
          nombre: tecnicoNombre,
        ),
        _buildFirmaBox(
          'Firma Cliente',
          firmaClientePath,
          nombre: atendidoPor,
        ),
      ],
    );
  }

  static Uint8List? _loadFirma(String path) {
    return _readImageResizedSync(path, maxSize: 400);
  }

  static pw.Widget _buildFirmaBox(String label, String? firmaPath, {String? nombre}) {
    Uint8List? firmaBytes;
    if (firmaPath != null) {
      firmaBytes = _loadFirma(firmaPath);
    }
    return pw.Container(
      width: 200,
      child: pw.Column(children: [
        if (firmaBytes != null)
          pw.Container(
            width: 160,
            height: 50,
            margin: const pw.EdgeInsets.only(bottom: 4),
            child: pw.Image(pw.MemoryImage(firmaBytes), fit: pw.BoxFit.contain),
          )
        else
          pw.SizedBox(height: 60),
        pw.Container(height: 1, color: PdfColors.black),
        pw.SizedBox(height: 4),
        pw.Text(label, style: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold)),
        if (nombre != null && nombre.isNotEmpty) ...[
          pw.SizedBox(height: 2),
          pw.Text(nombre, style: const pw.TextStyle(fontSize: 9)),
        ],
      ]),
    );
  }

  static pw.Widget _buildPublicidadSection(EmpresaConfigEntity? empresa, Uint8List? footerImgBytes) {
    if (empresa == null || empresa.footerActivo != true) return pw.SizedBox.shrink();
    final imgBytes = footerImgBytes;
    final hasText = empresa.footerTexto != null && empresa.footerTexto!.trim().isNotEmpty;
    final hasImg = imgBytes != null;
    if (!hasText && !hasImg) return pw.SizedBox.shrink();

    return pw.Container(
      margin: const pw.EdgeInsets.only(top: 20),
      padding: const pw.EdgeInsets.all(12),
      decoration: pw.BoxDecoration(
        border: pw.Border(top: pw.BorderSide(color: PdfColors.grey300, width: 0.5)),
      ),
      child: pw.Column(
        mainAxisSize: pw.MainAxisSize.min,
        children: [
          if (hasText)
            pw.Padding(
              padding: pw.EdgeInsets.only(bottom: hasImg ? 8 : 0),
              child: pw.Text(empresa.footerTexto!,
                  style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
                  textAlign: pw.TextAlign.center),
            ),
          if (hasImg)
            pw.Center(
              child: pw.Image(pw.MemoryImage(imgBytes), fit: pw.BoxFit.fitWidth),
            ),
        ],
      ),
    );
  }

  static pw.Widget _buildFooter(pw.Context ctx, InformeEntity informe) =>
      pw.Container(
        padding: const pw.EdgeInsets.only(top: 8),
        decoration: const pw.BoxDecoration(
            border: pw.Border(top: pw.BorderSide(color: PdfColors.grey400, width: 0.5))),
        child: pw.Row(mainAxisAlignment: pw.MainAxisAlignment.spaceBetween, children: [
          pw.Text('CodevNexus.tech',
              style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
          pw.Text('Pagina ${ctx.pageNumber} de ${ctx.pagesCount}',
              style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
          pw.Text('v${informe.version}', style: pw.TextStyle(fontSize: 8, color: PdfColors.grey600)),
        ]),
      );
}

class PdfActividad {
  final String actividad;
  final String observacion;
  PdfActividad({required this.actividad, required this.observacion});
}

class PdfRespuesta {
  final String? pregunta;
  final String? respuesta;
  final bool? isCumple;
  final String? observacion;
  PdfRespuesta({this.pregunta, this.respuesta, this.isCumple, this.observacion});
}

class PdfHallazgo {
  final String actividad;
  final String observacion;
  final String descripcionLarga;
  final List<String> fotos;
  PdfHallazgo({
    required this.actividad,
    this.observacion = '',
    this.descripcionLarga = '',
    this.fotos = const [],
  });
}

class PdfSfvCarga {
  final String equipo;
  final String pico;
  final String nominal;
  final String? fotoPath;
  PdfSfvCarga({required this.equipo, this.pico = '', this.nominal = '', this.fotoPath});
}

class PdfSfvEvidencia {
  final String titulo;
  final String descripcion;
  final List<String> fotos;
  PdfSfvEvidencia({required this.titulo, this.descripcion = '', this.fotos = const []});
}

class PdfSfvInspeccionCampo {
  final String etiqueta;
  final String valor;
  PdfSfvInspeccionCampo({required this.etiqueta, required this.valor});
}
