import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/preguntas_repository.dart';

class PreguntasListScreen extends ConsumerWidget {
  const PreguntasListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preguntasAsync = ref.watch(preguntasListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Banco de Preguntas')),
      body: preguntasAsync.when(
        data: (preguntas) => preguntas.isEmpty
            ? _buildEmpty(context)
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: preguntas.length,
                itemBuilder: (_, i) => _buildCard(context, ref, preguntas[i]),
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormDialog(context, ref, null),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.quiz_outlined, size: 64, color: AppColors.textHint.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('No hay preguntas', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Toque + para agregar'),
          ],
        ),
      );

  Widget _buildCard(BuildContext context, WidgetRef ref, PreguntaEntity pregunta) => Card(
        child: ExpansionTile(
          leading: CircleAvatar(
            backgroundColor: AppColors.tertiaryContainer,
            child: Text(pregunta.categoria.substring(0, 2).toUpperCase(),
                style: const TextStyle(color: AppColors.tertiary, fontSize: 11)),
          ),
          title: Text(pregunta.descripcionPregunta, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Wrap(
            spacing: 8,
            children: [
              Chip(label: Text(pregunta.categoria, style: const TextStyle(fontSize: 10))),
              Chip(label: Text(pregunta.tipoRespuesta, style: const TextStyle(fontSize: 10))),
              if (pregunta.esObligatoria)
                const Chip(label: Text('Obligatoria', style: TextStyle(fontSize: 10))),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (pregunta.subcategoria != null && pregunta.subcategoria!.isNotEmpty)
                    _detailRow('Subcategoria', pregunta.subcategoria!),
                  if (pregunta.unidadMedida != null && pregunta.unidadMedida!.isNotEmpty)
                    _detailRow('Unidad', pregunta.unidadMedida!),
                  if (pregunta.valorMinimo != null || pregunta.valorMaximo != null)
                    _detailRow('Rango', '${pregunta.valorMinimo ?? "-"} - ${pregunta.valorMaximo ?? "-"}'),
                  if (pregunta.normaReferencia != null && pregunta.normaReferencia!.isNotEmpty)
                    _detailRow('Norma', pregunta.normaReferencia!),
                  if (pregunta.opcionesSeleccion != null && pregunta.opcionesSeleccion!.isNotEmpty)
                    _detailRow('Opciones', pregunta.opcionesSeleccion!),
                  _detailRow('Aplica a', pregunta.aplicableTiposInforme),
                  _detailRow('Orden', pregunta.ordenDisplay.toString()),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton.icon(
                        onPressed: () => _showFormDialog(context, ref, pregunta),
                        icon: const Icon(Icons.edit, size: 18),
                        label: const Text('Editar'),
                      ),
                      const SizedBox(width: 8),
                      TextButton.icon(
                        onPressed: () => _confirmDelete(context, ref, pregunta),
                        icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                        label: const Text('Eliminar', style: TextStyle(color: AppColors.error)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _detailRow(String label, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 100,
              child: Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
            ),
            Expanded(child: Text(value, style: const TextStyle(fontSize: 13))),
          ],
        ),
      );

  // =============================================
  // FORM DIALOG (CREATE / EDIT)
  // =============================================

  Future<void> _showFormDialog(BuildContext context, WidgetRef ref, PreguntaEntity? pregunta) async {
    final result = await showDialog<PreguntaEntity>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PreguntaFormDialog(pregunta: pregunta),
    );

    if (result == null) return;

    try {
      if (pregunta != null) {
        await ref.read(preguntasRepositoryProvider).update(result);
      } else {
        await ref.read(preguntasRepositoryProvider).create(result);
      }
      ref.invalidate(preguntasListProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  // =============================================
  // DELETE with referential integrity check
  // =============================================

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref, PreguntaEntity pregunta) async {
    final repo = ref.read(preguntasRepositoryProvider);
    final referenced = await repo.isReferencedInInformes(pregunta.id!);

    if (!context.mounted) return;

    if (referenced) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('No se puede eliminar'),
          content: const Text('Esta pregunta esta siendo utilizada en uno o mas informes. Elimine las referencias primero.'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Entendido')),
          ],
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirmar eliminacion'),
        content: Text('¿Eliminar la pregunta "${pregunta.descripcionPregunta}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Eliminar', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(preguntasRepositoryProvider).delete(pregunta.id!);
      ref.invalidate(preguntasListProvider);
    }
  }
}

class _PreguntaFormDialog extends StatefulWidget {
  final PreguntaEntity? pregunta;
  const _PreguntaFormDialog({this.pregunta});

  @override
  State<_PreguntaFormDialog> createState() => _PreguntaFormDialogState();
}

class _PreguntaFormDialogState extends State<_PreguntaFormDialog> {
  late final TextEditingController _catCtrl;
  late final TextEditingController _subCatCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _opcionesCtrl;
  late final TextEditingController _unidadCtrl;
  late final TextEditingController _minCtrl;
  late final TextEditingController _maxCtrl;
  late final TextEditingController _normaCtrl;
  late final TextEditingController _ordenCtrl;

  late String _tipoResp;
  late bool _esObligatoria;
  late List<String> _tiposAplicables;

  bool get _isEditing => widget.pregunta != null;

  static const _tipos = ['Residencial', 'Comercial', 'Industrial'];

  @override
  void initState() {
    super.initState();
    final p = widget.pregunta;
    _catCtrl = TextEditingController(text: p?.categoria ?? '');
    _subCatCtrl = TextEditingController(text: p?.subcategoria ?? '');
    _descCtrl = TextEditingController(text: p?.descripcionPregunta ?? '');
    _opcionesCtrl = TextEditingController(text: p?.opcionesSeleccion ?? '');
    _unidadCtrl = TextEditingController(text: p?.unidadMedida ?? '');
    _minCtrl = TextEditingController(text: p?.valorMinimo?.toString() ?? '');
    _maxCtrl = TextEditingController(text: p?.valorMaximo?.toString() ?? '');
    _normaCtrl = TextEditingController(text: p?.normaReferencia ?? '');
    _ordenCtrl = TextEditingController(text: p?.ordenDisplay.toString() ?? '0');

    _tipoResp = p?.tipoRespuesta ?? 'SiNo';
    _esObligatoria = p?.esObligatoria ?? true;
    _tiposAplicables = (p?.aplicableTiposInforme ?? '[]')
        .replaceAll('[', '')
        .replaceAll(']', '')
        .replaceAll('"', '')
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    if (_tiposAplicables.isEmpty) {
      _tiposAplicables = ['Residencial', 'Comercial', 'Industrial'];
    }
  }

  @override
  void dispose() {
    _catCtrl.dispose();
    _subCatCtrl.dispose();
    _descCtrl.dispose();
    _opcionesCtrl.dispose();
    _unidadCtrl.dispose();
    _minCtrl.dispose();
    _maxCtrl.dispose();
    _normaCtrl.dispose();
    _ordenCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final desc = _descCtrl.text.trim();
    final cat = _catCtrl.text.trim();
    if (desc.isEmpty || cat.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete los campos obligatorios (Categoria y Descripcion)'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }
    Navigator.of(context).pop(PreguntaEntity(
      id: widget.pregunta?.id,
      categoria: cat,
      subcategoria: _subCatCtrl.text.trim().isEmpty ? null : _subCatCtrl.text.trim(),
      descripcionPregunta: desc,
      tipoRespuesta: _tipoResp,
      opcionesSeleccion: _tipoResp == 'Seleccion' ? _opcionesCtrl.text.trim() : null,
      unidadMedida: _tipoResp == 'Numerico' ? _unidadCtrl.text.trim() : null,
      valorMinimo: _tipoResp == 'Numerico' ? double.tryParse(_minCtrl.text.trim()) : null,
      valorMaximo: _tipoResp == 'Numerico' ? double.tryParse(_maxCtrl.text.trim()) : null,
      normaReferencia: _normaCtrl.text.trim().isEmpty ? null : _normaCtrl.text.trim(),
      esObligatoria: _esObligatoria,
      ordenDisplay: int.tryParse(_ordenCtrl.text.trim()) ?? 0,
      aplicableTiposInforme: '["${_tiposAplicables.join('","')}"]',
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEditing ? 'Editar Pregunta' : 'Nueva Pregunta'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _catCtrl,
              decoration: const InputDecoration(labelText: 'Categoria *', isDense: true),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _subCatCtrl,
              decoration: const InputDecoration(labelText: 'Subcategoria', isDense: true),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: 'Descripcion de la pregunta *', isDense: true),
              maxLines: 3,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _tipoResp,
              decoration: const InputDecoration(labelText: 'Tipo de Respuesta *', isDense: true, contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [
                DropdownMenuItem(value: 'SiNo', child: Text('Si / No')),
                DropdownMenuItem(value: 'CumpleNoCumple', child: Text('Cumple / No Cumple')),
                DropdownMenuItem(value: 'Numerico', child: Text('Numerico')),
                DropdownMenuItem(value: 'TextoLibre', child: Text('Texto Libre')),
                DropdownMenuItem(value: 'Seleccion', child: Text('Seleccion')),
                DropdownMenuItem(value: 'FotoObligatoria', child: Text('Foto Obligatoria')),
              ],
              onChanged: (v) {
                if (v != null && v != _tipoResp) setState(() => _tipoResp = v);
              },
            ),
            if (_tipoResp == 'Seleccion') ...[
              const SizedBox(height: 8),
              TextField(
                controller: _opcionesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Opciones (separadas por coma) *',
                  hintText: 'Opcion A, Opcion B, Opcion C',
                  isDense: true,
                ),
              ),
            ],
            if (_tipoResp == 'Numerico') ...[
              const SizedBox(height: 8),
              TextField(
                controller: _unidadCtrl,
                decoration: const InputDecoration(labelText: 'Unidad de Medida', hintText: 'kW, A, V, mm2', isDense: true),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _minCtrl,
                      decoration: const InputDecoration(labelText: 'Valor Minimo', isDense: true),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _maxCtrl,
                      decoration: const InputDecoration(labelText: 'Valor Maximo', isDense: true),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            TextField(
              controller: _normaCtrl,
              decoration: const InputDecoration(labelText: 'Norma de Referencia', hintText: 'NEC, IEEE, RETIE', isDense: true),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _ordenCtrl,
              decoration: const InputDecoration(labelText: 'Orden de Visualizacion', isDense: true),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              title: const Text('Obligatoria'),
              value: _esObligatoria,
              onChanged: (v) => setState(() => _esObligatoria = v),
              dense: true,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 8),
            const Text('Aplica a tipos de informe:', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
            const SizedBox(height: 4),
            ..._tipos.map((tipo) => CheckboxListTile(
                  title: Text(tipo, style: const TextStyle(fontSize: 13)),
                  value: _tiposAplicables.contains(tipo),
                  onChanged: (v) {
                    setState(() {
                      if (v == true) {
                        _tiposAplicables.add(tipo);
                      } else {
                        _tiposAplicables.remove(tipo);
                      }
                    });
                  },
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                )),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Cancelar')),
        ElevatedButton(
          onPressed: _save,
          child: Text(_isEditing ? 'Actualizar' : 'Guardar'),
        ),
      ],
    );
  }
}

final preguntasListProvider = FutureProvider<List<PreguntaEntity>>((ref) async {
  final repo = ref.watch(preguntasRepositoryProvider);
  return repo.getAll();
});
