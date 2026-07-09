import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/datasources/local/servitec_database.dart';
import '../../../data/repositories/informes_repository.dart';

class BancoInspeccionScreen extends ConsumerWidget {
  const BancoInspeccionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(bancoInspeccionProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Inspeccion SFV')),
      body: async.when(
        data: (lista) => lista.isEmpty
            ? _empty(context)
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: lista.length,
                itemBuilder: (_, i) => _card(context, ref, lista[i]),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _empty(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.engineering_outlined, size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay campos', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para agregar'),
          ],
        ),
      );

  Widget _card(BuildContext context, WidgetRef ref, BancoInspeccionSfvData c) => Card(
        child: ListTile(
          leading: Icon(
            c.isGlobal ? Icons.cloud : Icons.local_offer,
            color: c.isGlobal ? AppColors.secondary : AppColors.primary,
          ),
          title: Text(c.etiqueta),
          subtitle: Text(
            c.tipoInput == 'dropdown'
                ? 'Dropdown: ${_parseOpciones(c.opciones).join(", ")}'
                : 'Texto libre - Orden: ${c.ordenDisplay}',
            style: const TextStyle(fontSize: 12),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: AppColors.info),
                onPressed: () => _showAddDialog(context, ref, editing: c),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                onPressed: () async {
                  final ok = await ref.read(informesRepositoryProvider).deleteCampoInspeccion(c.id);
                  if (context.mounted) {
                    if (ok) {
                      ref.invalidate(bancoInspeccionProvider);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('No se puede eliminar: esta en uso en un informe'),
                          backgroundColor: AppColors.warning,
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ),
      );

  List<String> _parseOpciones(String? json) {
    if (json == null || json.isEmpty) return [];
    try {
      return List<String>.from(jsonDecode(json) as List);
    } catch (_) {
      return [];
    }
  }

  void _showAddDialog(BuildContext context, WidgetRef ref, {BancoInspeccionSfvData? editing}) {
    final etiquetaCtrl = TextEditingController(text: editing?.etiqueta ?? '');
    final claveCtrl = TextEditingController(text: editing?.clave ?? '');
    final opcionesCtrl = TextEditingController(text: _parseOpciones(editing?.opciones).join(', '));
    final ordenCtrl = TextEditingController(text: editing?.ordenDisplay.toString() ?? '0');
    String tipoInput = editing?.tipoInput ?? 'text';
    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(editing == null ? 'Nuevo Campo' : 'Editar Campo'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: etiquetaCtrl,
                  decoration: const InputDecoration(labelText: 'Etiqueta (ej: VOLTAJE DE TRABAJO)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: claveCtrl,
                  decoration: const InputDecoration(labelText: 'Clave (ej: voltaje_trabajo)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: tipoInput,
                  decoration: const InputDecoration(labelText: 'Tipo de input', border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'text', child: Text('Texto libre')),
                    DropdownMenuItem(value: 'dropdown', child: Text('Dropdown')),
                  ],
                  onChanged: (v) {
                    final newVal = v ?? 'text';
                    if (newVal != tipoInput) setState(() => tipoInput = newVal);
                  },
                ),
                if (tipoInput == 'dropdown') ...[
                  const SizedBox(height: 12),
                  TextField(
                    controller: opcionesCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Opciones (separadas por coma)',
                      hintText: 'SI, NO',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: ordenCtrl,
                  decoration: const InputDecoration(labelText: 'Orden', border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
            ElevatedButton(
              onPressed: () async {
                final et = etiquetaCtrl.text.trim();
                final cl = claveCtrl.text.trim();
                if (et.isEmpty || cl.isEmpty) {
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    const SnackBar(content: Text('Etiqueta y clave son obligatorios'), backgroundColor: Colors.orange),
                  );
                  return;
                }
                final orden = int.tryParse(ordenCtrl.text.trim()) ?? 0;
                String? opcionesJson;
                if (tipoInput == 'dropdown' && opcionesCtrl.text.trim().isNotEmpty) {
                  final opts = opcionesCtrl.text
                      .split(',')
                      .map((s) => s.trim())
                      .where((s) => s.isNotEmpty)
                      .toList();
                  opcionesJson = jsonEncode(opts);
                }
                final repo = ref.read(informesRepositoryProvider);
                if (editing != null) {
                  await repo.updateCampoInspeccion(editing.copyWith(
                    etiqueta: et,
                    clave: cl,
                    tipoInput: tipoInput,
                    opciones: Value(opcionesJson),
                    ordenDisplay: orden,
                  ));
                } else {
                  await repo.createCampoInspeccion(et, cl, tipoInput, opcionesJson, orden);
                }
                if (ctx.mounted) Navigator.pop(ctx);
                ref.invalidate(bancoInspeccionProvider);
              },
              child: const Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}

final bancoInspeccionProvider = FutureProvider<List<BancoInspeccionSfvData>>((ref) async {
  final repo = ref.watch(informesRepositoryProvider);
  return repo.getBancoInspeccionSfv();
});
