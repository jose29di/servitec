import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../data/datasources/local/servitec_database.dart';
import '../../../data/repositories/informes_repository.dart';

class BancoEvidenciasScreen extends ConsumerWidget {
  const BancoEvidenciasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(bancoEvidenciasProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Evidencias SFV')),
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
            Icon(Icons.photo_library_outlined, size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay evidencias', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para agregar'),
          ],
        ),
      );

  Widget _card(BuildContext context, WidgetRef ref, BancoEvidenciaSfv e) => Card(
        child: ListTile(
          leading: Icon(
            e.isGlobal ? Icons.cloud : Icons.local_offer,
            color: e.isGlobal ? AppColors.secondary : AppColors.primary,
          ),
          title: Text(e.titulo),
          subtitle: e.descripcionDefault != null && e.descripcionDefault!.isNotEmpty
              ? Text(e.descripcionDefault!, maxLines: 2, overflow: TextOverflow.ellipsis)
              : null,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit, color: AppColors.info),
                onPressed: () => _showAddDialog(context, ref, editing: e),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, color: AppColors.error),
                onPressed: () async {
                  final ok = await ref.read(informesRepositoryProvider).deleteEvidenciaSfv(e.id);
                  if (context.mounted) {
                    if (ok) {
                      ref.invalidate(bancoEvidenciasProvider);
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

  void _showAddDialog(BuildContext context, WidgetRef ref, {BancoEvidenciaSfv? editing}) {
    final tituloCtrl = TextEditingController(text: editing?.titulo ?? '');
    final descCtrl = TextEditingController(text: editing?.descripcionDefault ?? '');
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(editing == null ? 'Nueva Evidencia' : 'Editar Evidencia'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tituloCtrl,
              decoration: const InputDecoration(labelText: 'Titulo', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Descripcion default (opcional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              final t = tituloCtrl.text.trim();
              if (t.isEmpty) {
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('El titulo es obligatorio'), backgroundColor: Colors.orange),
                );
                return;
              }
              final repo = ref.read(informesRepositoryProvider);
              if (editing != null) {
                await repo.updateEvidenciaSfv(editing.copyWith(
                  titulo: t,
                  descripcionDefault: Value(descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim()),
                ));
              } else {
                await repo.createEvidenciaSfv(t, descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim());
              }
              if (ctx.mounted) Navigator.pop(ctx);
              ref.invalidate(bancoEvidenciasProvider);
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}

final bancoEvidenciasProvider = FutureProvider<List<BancoEvidenciaSfv>>((ref) async {
  final repo = ref.watch(informesRepositoryProvider);
  return repo.getBancoEvidenciasSfv();
});
