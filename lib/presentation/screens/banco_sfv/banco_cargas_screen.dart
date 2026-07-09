import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/datasources/local/servitec_database.dart';
import '../../../data/repositories/informes_repository.dart';

class BancoCargasScreen extends ConsumerWidget {
  const BancoCargasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(bancoCargasProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Cargas SFV')),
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
            Icon(Icons.electrical_services_outlined, size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay cargas', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para agregar'),
          ],
        ),
      );

  Widget _card(BuildContext context, WidgetRef ref, BancoCargaSfv c) => Card(
        child: ListTile(
          leading: Icon(
            c.isGlobal ? Icons.cloud : Icons.local_offer,
            color: c.isGlobal ? AppColors.secondary : AppColors.primary,
          ),
          title: Text(c.nombre),
          subtitle: c.picoDefault != null
              ? Text('Pico: ${c.picoDefault}A - Nominal: ${c.nominalDefault ?? '-'}A')
              : null,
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
                  final ok = await ref.read(informesRepositoryProvider).deleteCargaSfv(c.id);
                  if (context.mounted) {
                    if (ok) {
                      ref.invalidate(bancoCargasProvider);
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

  void _showAddDialog(BuildContext context, WidgetRef ref, {BancoCargaSfv? editing}) {
    final nombreCtrl = TextEditingController(text: editing?.nombre ?? '');
    final picoCtrl = TextEditingController(text: editing?.picoDefault?.toString() ?? '');
    final nominalCtrl = TextEditingController(text: editing?.nominalDefault?.toString() ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(editing == null ? 'Nueva Carga' : 'Editar Carga'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nombreCtrl,
              decoration: const InputDecoration(labelText: 'Nombre del equipo', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: picoCtrl,
                    decoration: const InputDecoration(labelText: 'Pico (A)', border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: nominalCtrl,
                    decoration: const InputDecoration(labelText: 'Nominal (A)', border: OutlineInputBorder()),
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              final n = nombreCtrl.text.trim();
              if (n.isEmpty) {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('El nombre de la carga es obligatorio'), backgroundColor: Colors.orange),
                );
                return;
              }
              final pico = double.tryParse(picoCtrl.text.trim());
              final nominal = double.tryParse(nominalCtrl.text.trim());
              final repo = ref.read(informesRepositoryProvider);
              if (editing != null) {
                await repo.updateCargaSfv(editing.copyWith(
                  nombre: n,
                  picoDefault: Value(pico),
                  nominalDefault: Value(nominal),
                ));
              } else {
                await repo.createCargaSfv(n, pico, nominal);
              }
              if (ctx.mounted) Navigator.pop(ctx);
              ref.invalidate(bancoCargasProvider);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}

final bancoCargasProvider = FutureProvider<List<BancoCargaSfv>>((ref) async {
  final repo = ref.watch(informesRepositoryProvider);
  return repo.getBancoCargasSfv();
});
