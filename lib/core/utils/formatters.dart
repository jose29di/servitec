import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

/// Formatters para inputs de texto en la app.
class Formatters {
  Formatters._();

  /// Formatter para RUC (solo digitos, max 13).
  static TextInputFormatter ruc() => TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final filtered = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
          if (filtered.length > AppConstants.rucLength) {
            return oldValue;
          }
          return TextEditingValue(
            text: filtered,
            selection: TextSelection.collapsed(offset: filtered.length),
          );
        },
      );

  /// Formatter para Cedula (solo digitos, max 10).
  static TextInputFormatter cedula() => TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final filtered = newValue.text.replaceAll(RegExp(r'[^\d]'), '');
          if (filtered.length > AppConstants.cedulaLength) {
            return oldValue;
          }
          return TextEditingValue(
            text: filtered,
            selection: TextSelection.collapsed(offset: filtered.length),
          );
        },
      );

  /// Formatter para Pasaporte (letras + numeros, max 12).
  static TextInputFormatter pasaporte() => TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final filtered = newValue.text.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');
          if (filtered.length > AppConstants.pasaporteMaxLength) {
            return oldValue;
          }
          return TextEditingValue(
            text: filtered,
            selection: TextSelection.collapsed(offset: filtered.length),
          );
        },
      );

  /// Formatter para telefono (solo digitos, max 10).
  static TextInputFormatter telefono() => FilteringTextInputFormatter.allow(
        RegExp(r'^\d{0,10}$'),
      );

  /// Formatter para solo letras y espacios.
  static TextInputFormatter soloLetras() => FilteringTextInputFormatter.allow(
        RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]'),
      );

  /// Formatter para solo numeros.
  static TextInputFormatter soloNumeros() => FilteringTextInputFormatter.digitsOnly;

  /// Formatter para texto en mayusculas.
  static TextInputFormatter mayusculas() => TextInputFormatter.withFunction(
        (oldValue, newValue) => TextEditingValue(
          text: newValue.text.toUpperCase(),
          selection: TextSelection.collapsed(
            offset: newValue.selection.baseOffset.clamp(0, newValue.text.length),
          ),
        ),
      );

  /// Formatter para capitalizar primera letra de cada palabra.
  static TextInputFormatter capitalizar() => TextInputFormatter.withFunction(
        (oldValue, newValue) {
          final text = newValue.text;
          if (text.isEmpty) return newValue;
          final words = text.split(' ');
          for (int i = 0; i < words.length; i++) {
            if (words[i].isNotEmpty) {
              words[i] = words[i][0].toUpperCase() + words[i].substring(1).toLowerCase();
            }
          }
          final result = words.join(' ');
          final offset = newValue.selection.baseOffset.clamp(0, result.length);
          return TextEditingValue(
            text: result,
            selection: TextSelection.collapsed(offset: offset),
          );
        },
      );

  /// Formatter para limitar longitud.
  static TextInputFormatter limitarLongitud(int max) =>
      LengthLimitingTextInputFormatter(max);

  /// Formatter para cantidad decimal (2 decimales).
  static TextInputFormatter decimal() => FilteringTextInputFormatter.allow(
        RegExp(r'^\d*\.?\d{0,2}$'),
      );
}

/// Utilidades de formato para mostrar datos.
class FormatUtils {
  FormatUtils._();

  /// Formatea una fecha a string.
  static String formatDate(DateTime? date) {
    if (date == null) return 'N/A';
    return DateFormat(AppConstants.dateFormat).format(date);
  }

  /// Formatea fecha y hora.
  static String formatDateTime(DateTime? date) {
    if (date == null) return 'N/A';
    return DateFormat(AppConstants.dateTimeFormat).format(date);
  }

  /// Formatea hora.
  static String formatTime(DateTime? date) {
    if (date == null) return 'N/A';
    return DateFormat(AppConstants.timeFormat).format(date);
  }

  /// Formatea fecha ISO 8601.
  static String formatIso(DateTime date) {
    return DateFormat(AppConstants.isoFormat).format(date);
  }

  /// Parsea fecha ISO 8601.
  static DateTime? parseIso(String? iso) {
    if (iso == null || iso.isEmpty) return null;
    return DateTime.tryParse(iso);
  }

  /// Formatea un RUC con separador.
  static String formatRuc(String ruc) {
    if (ruc.length != 13) return ruc;
    return '${ruc.substring(0, 10)}-${ruc.substring(10)}';
  }

  /// Formatea una cedula con guion.
  static String formatCedula(String cedula) {
    if (cedula.length != 10) return cedula;
    return '${cedula.substring(0, 9)}-${cedula.substring(9)}';
  }

  /// Formatea telefono ecuatoriano.
  static String formatTelefono(String telefono) {
    if (telefono.length == 10) {
      return '${telefono.substring(0, 4)}-${telefono.substring(4)}';
    }
    return telefono;
  }

  /// Trunca texto con elipsis.
  static String truncate(String text, int max) {
    if (text.length <= max) return text;
    return '${text.substring(0, max)}...';
  }

  /// Capitaliza la primera letra.
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  /// Formatea bytes a legible (KB, MB).
  static String formatBytes(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1048576) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / 1048576).toStringAsFixed(1)} MB';
  }

  /// Formatea un estado a texto legible.
  static String formatEstado(String estado) {
    return estado
        .split('_')
        .map((w) => w.isEmpty ? w : '${w[0]}${w.substring(1).toLowerCase()}')
        .join(' ');
  }

  /// Genera las iniciales de un nombre.
  static String iniciales(String nombre) {
    final parts = nombre.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }
}
