import 'dart:io';

import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> requestDownloadPermission(BuildContext context) async {
  if (!Platform.isAndroid) return true;

  if (await Permission.manageExternalStorage.isGranted) return true;

  final result = await Permission.manageExternalStorage.request();
  if (result.isGranted) return true;

  if (result.isPermanentlyDenied && context.mounted) {
    final shouldOpen = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Permiso de Almacenamiento'),
        content: const Text(
          'Para guardar archivos en Descargas, debe habilitar el permiso '
          '"Acceso a todos los archivos" en Configuracion > ServiTec.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ir a Configuracion'),
          ),
        ],
      ),
    );
    if (shouldOpen == true) {
      await openAppSettings();
    }
  }
  return false;
}
