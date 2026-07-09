import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:signature/signature.dart';

import '../../core/constants/app_colors.dart';

class SignaturePadDialog extends StatefulWidget {
  final String? initialSignaturePath;

  const SignaturePadDialog({super.key, this.initialSignaturePath});

  static Future<String?> show(BuildContext context, {String? initialSignaturePath}) async {
    return showDialog<String>(
      context: context,
      builder: (_) => SignaturePadDialog(initialSignaturePath: initialSignaturePath),
    );
  }

  @override
  State<SignaturePadDialog> createState() => _SignaturePadDialogState();
}

class _SignaturePadDialogState extends State<SignaturePadDialog> {
  final _controller = SignatureController(
    penStrokeWidth: 3,
    penColor: Colors.black,
    exportPenColor: Colors.black,
    exportBackgroundColor: Colors.white,
  );
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      child: SizedBox(
        width: 600,
        height: 500,
        child: Column(
          children: [
            AppBar(
              title: const Text('Firma Digital'),
              leading: IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                if (!_isSaving)
                  TextButton(
                    onPressed: () {
                      _controller.clear();
                      setState(() {});
                    },
                    child: const Text('Limpiar'),
                  ),
                if (!_isSaving)
                  FilledButton(
                    onPressed: _saveSignature,
                    child: const Text('Aceptar'),
                  ),
                if (_isSaving)
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Signature(
                  controller: _controller,
                  height: 400,
                  width: 600,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                _controller.points.toString(),
                style: const TextStyle(color: AppColors.textSecondary, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveSignature() async {
    if (_controller.points.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dibuje una firma primero'), backgroundColor: AppColors.warning),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final dir = await getApplicationDocumentsDirectory();
      final signDir = Directory('${dir.path}/signatures');
      if (!await signDir.exists()) {
        await signDir.create(recursive: true);
      }

      final data = await _controller.toPngBytes();
      if (data == null) throw Exception('No se pudo generar la firma');

      final fileName = 'firma_${DateTime.now().millisecondsSinceEpoch}.png';
      final filePath = '${signDir.path}/$fileName';
      await File(filePath).writeAsBytes(data);

      if (mounted) {
        Navigator.pop(context, filePath);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }
}
