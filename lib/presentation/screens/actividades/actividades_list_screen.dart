import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/actividades_repository.dart';

class ActividadesListScreen extends ConsumerWidget {
  const ActividadesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actividadesAsync = ref.watch(actividadesListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Actividades')),
      body: actividadesAsync.when(
        data: (actividades) => actividades.isEmpty
            ? _buildEmpty(context)
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: actividades.length,
                itemBuilder: (_, i) => _buildCard(context, ref, actividades[i]),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.construction_outlined, size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay actividades', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para agregar'),
          ],
        ),
      );

  Widget _buildCard(BuildContext context, WidgetRef ref, ActividadEntity actividad) => Card(
        child: ListTile(
          leading: Icon(
            actividad.isGlobal ? Icons.cloud : Icons.local_activity,
            color: actividad.isGlobal ? AppColors.secondary : AppColors.primary,
          ),
          title: Text(actividad.descripcionActividad),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error),
            onPressed: () async {
              await ref.read(actividadesRepositoryProvider).delete(actividad.id!);
              ref.invalidate(actividadesListProvider);
            },
          ),
        ),
      );

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nueva Actividad'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Descripcion de la actividad'),
          maxLines: 3,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              if (ctrl.text.trim().isNotEmpty) {
                await ref.read(actividadesRepositoryProvider).create(
                      ActividadEntity(descripcionActividad: ctrl.text.trim()),
                    );
                if (ctx.mounted) Navigator.pop(ctx);
                ref.invalidate(actividadesListProvider);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }
}

final actividadesListProvider = FutureProvider<List<ActividadEntity>>((ref) async {
  final repo = ref.watch(actividadesRepositoryProvider);
  return repo.getAll();
});