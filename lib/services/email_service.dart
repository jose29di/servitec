import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:share_plus/share_plus.dart';

import '../core/constants/app_constants.dart';

class EmailService {
  final Dio _dio;
  final FlutterSecureStorage _secureStorage;

  EmailService(this._dio, this._secureStorage);

  static String? _cachedApiKey;

  Future<String?> _getApiKey() async {
    if (_cachedApiKey != null) return _cachedApiKey;
    _cachedApiKey = await _secureStorage.read(key: AppConstants.keyEmailApiKey);
    return _cachedApiKey;
  }

  Future<String?> _getFromEmail() async {
    return _secureStorage.read(key: AppConstants.keyEmailFrom);
  }

  Future<bool> isConfigured() async {
    final key = await _getApiKey();
    return key != null && key.isNotEmpty;
  }

  static void clearCache() {
    _cachedApiKey = null;
  }

  Future<bool> sendViaShare(String pdfPath, String clienteEmail, {String? clienteNombre, String? codigoInforme}) async {
    try {
      final file = File(pdfPath);
      if (!await file.exists()) return false;

      final subject = clienteNombre != null && codigoInforme != null
          ? 'Informe Tecnico - $clienteNombre - $codigoInforme'
          : 'Informe Tecnico ServiTec';

      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(pdfPath)],
          text: subject,
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> sendViaApi({
    required String pdfPath,
    required String clienteEmail,
    String? clienteNombre,
    String? codigoInforme,
  }) async {
    final apiKey = await _getApiKey();
    if (apiKey == null) return false;

    final fromEmail = await _getFromEmail() ?? 'reportes@servitec.com';
    final subject = clienteNombre != null && codigoInforme != null
        ? 'Informe Tecnico - $clienteNombre - $codigoInforme'
        : 'Informe Tecnico ServiTec';

    try {
      final pdfBytes = await File(pdfPath).readAsBytes();
      final pdfBase64 = base64Encode(pdfBytes);

      final htmlContent = '''
        <h2>Informe Tecnico ServiTec</h2>
        <p>Estimado/a ${clienteNombre ?? 'Cliente'},</p>
        <p>Adjunto encontrara el informe tecnico <strong>$codigoInforme</strong>.</p>
        <p>Saludos cordiales,<br/>Equipo ServiTec</p>
      ''';

      await _dio.post(
        'https://api.resend.com/emails',
        options: Options(
          headers: {
            'Authorization': 'Bearer $apiKey',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'from': 'ServiTec <$fromEmail>',
          'to': [clienteEmail],
          'subject': subject,
          'html': htmlContent,
          'attachments': [
            {
              'filename': '${codigoInforme ?? "informe"}.pdf',
              'content': pdfBase64,
            }
          ],
        },
      );
      return true;
    } catch (_) {
      return false;
    }
  }
}
