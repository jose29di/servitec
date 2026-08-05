import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/hash_utils.dart';
import '../../../core/utils/validators.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/entities/entities.dart';
import '../../../data/repositories/clientes_repository.dart';
import '../../../data/repositories/sucursales_repository.dart';
import '../informes/informes_list_screen.dart';

class ClienteFormScreen extends ConsumerStatefulWidget {
  final ClienteEntity? cliente;

  const ClienteFormScreen({super.key, this.cliente});

  @override
  ConsumerState<ClienteFormScreen> createState() => _ClienteFormScreenState();
}

class _ClienteFormScreenState extends ConsumerState<ClienteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _documentoController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _direccionController = TextEditingController();
  final _sucursalDireccionController = TextEditingController();
  final _sucursalContactoController = TextEditingController();

  String _tipoDocumento = AppConstants.docRuc;
  String _tipoCliente = 'Residencial';
  bool _sinDocumento = false;
  bool _isSaving = false;
  List<SucursalEntity> _sucursales = [];

  bool get _isEditing => widget.cliente != null;

  @override
  void initState() {
    super.initState();
    if (widget.cliente != null) {
      final c = widget.cliente!;
      _nombreController.text = c.nombreCliente;
      _documentoController.text = c.numeroDocumento;
      _emailController.text = c.emailContacto ?? '';
      _telefonoController.text = c.telefonoContacto ?? '';
      _direccionController.text = c.direccionFiscal ?? '';
      _tipoDocumento = c.tipoDocumento;
      _tipoCliente = c.tipoCliente;
      if (c.tipoDocumento == AppConstants.docSinDocumento) {
        _sinDocumento = true;
      }
      _loadSucursales();
    }
  }

  Future<void> _loadSucursales() async {
    final id = widget.cliente!.id;
    if (id == null) return;
    final repo = ref.read(sucursalesRepositoryProvider);
    final sucursales = await repo.getByCliente(id);
    if (mounted) setState(() => _sucursales = sucursales);
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _documentoController.dispose();
    _emailController.dispose();
    _telefonoController.dispose();
    _direccionController.dispose();
    _sucursalDireccionController.dispose();
    _sucursalContactoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Editar Cliente' : 'Nuevo Cliente'),
        actions: [
          if (_isEditing)
            IconButton(icon: const Icon(Icons.delete), onPressed: _delete),
        ],
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SwitchListTile(
                title: const Text('Sin documento de identidad'),
                subtitle: const Text(
                    'Activar si no se conoce el RUC, cedula o pasaporte'),
                value: _sinDocumento,
                onChanged: (v) => setState(() {
                  _sinDocumento = v;
                  _documentoController.clear();
                  if (!v) {
                    _tipoDocumento = AppConstants.docRuc;
                  }
                }),
              ),
              if (!_sinDocumento) ...[
                _buildTipoDocumentoSelector(),
                const SizedBox(height: 16),
              ],
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre / Razon Social',
                  prefixIcon: Icon(Icons.business),
                ),
                validator: (v) =>
                    Validators.validarNombre(v, fieldName: 'Nombre'),
              ),
              if (!_sinDocumento) ...[
                const SizedBox(height: 16),
                TextFormField(
                  controller: _documentoController,
                  decoration: const InputDecoration(
                    labelText: 'Numero de Documento',
                    prefixIcon: Icon(Icons.badge),
                  ),
                  inputFormatters: [
                    if (_tipoDocumento == AppConstants.docRuc) Formatters.ruc(),
                    if (_tipoDocumento == AppConstants.docCedula) Formatters.cedula(),
                    if (_tipoDocumento == AppConstants.docPasaporte) Formatters.pasaporte(),
                  ],
                  validator: (v) =>
                      Validators.validarDocumento(v, _tipoDocumento),
                ),
              ],
              const SizedBox(height: 16),
              _buildTipoClienteSelector(),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email (opcional)',
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (v) => (v != null && v.isNotEmpty)
                    ? Validators.validarEmail(v)
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _telefonoController,
                decoration: const InputDecoration(
                  labelText: 'Telefono (opcional)',
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
                inputFormatters: [Formatters.telefono()],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _direccionController,
                decoration: const InputDecoration(
                  labelText: 'Direccion (opcional)',
                  prefixIcon: Icon(Icons.location_on),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _isSaving ? null : _save,
                icon: _isSaving
                    ? const SizedBox(
                        width: 16, height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.save),
                label: Text(_isEditing ? 'Actualizar' : 'Guardar'),
              ),
              if (_isEditing) ...[
                const SizedBox(height: 32),
                const Divider(),
                const SizedBox(height: 16),
                _buildSucursalesSection(),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTipoDocumentoSelector() => SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: AppConstants.docRuc, label: Text('RUC')),
          ButtonSegment(value: AppConstants.docCedula, label: Text('Cedula')),
          ButtonSegment(
              value: AppConstants.docPasaporte, label: Text('Pasaporte')),
        ],
        selected: {_tipoDocumento},
        onSelectionChanged: (sel) => setState(() {
          _tipoDocumento = sel.first;
          _documentoController.clear();
        }),
      );

  Widget _buildTipoClienteSelector() => SegmentedButton<String>(
        segments: const [
          ButtonSegment(value: 'Residencial', label: Text('Residencial')),
          ButtonSegment(value: 'Comercial', label: Text('Comercial')),
          ButtonSegment(value: 'Industrial', label: Text('Industrial')),
        ],
        selected: {_tipoCliente},
        onSelectionChanged: (sel) => setState(() => _tipoCliente = sel.first),
      );

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final repo = ref.read(clientesRepositoryProvider);

      final String tipoDoc;
      final String numDoc;
      final String identificacionRuc;

      if (_sinDocumento) {
        tipoDoc = AppConstants.docSinDocumento;
        numDoc = AppConstants.sinDocumentoPlaceholder;
        identificacionRuc = (_isEditing && widget.cliente != null)
            ? widget.cliente!.identificacionRuc
            : HashUtils.compositeKey(
                AppConstants.docSinDocumento, const Uuid().v4());
      } else {
        tipoDoc = _tipoDocumento;
        numDoc = _documentoController.text.trim();
        identificacionRuc = HashUtils.compositeKey(tipoDoc, numDoc);
      }

      final existente = await repo.getByIdentificacion(identificacionRuc);
      if (existente != null && existente.id != widget.cliente?.id) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Ya existe un cliente registrado con ese documento'),
              backgroundColor: AppColors.warning,
            ),
          );
        }
        return;
      }

      final cliente = ClienteEntity(
        id: widget.cliente?.id,
        idGlobal: widget.cliente?.idGlobal,
        nombreCliente: _nombreController.text.trim(),
        tipoDocumento: tipoDoc,
        numeroDocumento: numDoc,
        identificacionRuc: identificacionRuc,
        tipoCliente: _tipoCliente,
        emailContacto: _emailController.text.trim().isEmpty
            ? null
            : _emailController.text.trim(),
        telefonoContacto: _telefonoController.text.trim().isEmpty
            ? null
            : _telefonoController.text.trim(),
        direccionFiscal: _direccionController.text.trim().isEmpty
            ? null
            : _direccionController.text.trim(),
      );

      if (_isEditing) {
        await repo.update(cliente);
      } else {
        await repo.create(cliente);
      }

      if (mounted) {
        ref.invalidate(informesByTecnicoProvider);
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(_isEditing ? 'Cliente actualizado' : 'Cliente creado'),
            backgroundColor: AppColors.success,
          ),
        );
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

  Future<void> _delete() async {
    if (widget.cliente?.id == null) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar Cliente'),
        content: Text('Desea eliminar a "${widget.cliente!.nombreCliente}"?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancelar')),
          ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Eliminar')),
        ],
      ),
    );

    if (confirmed == true) {
      await ref
          .read(clientesRepositoryProvider)
          .delete(widget.cliente!.id!);
      if (mounted) {
        ref.invalidate(informesByTecnicoProvider);
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Cliente eliminado'),
              backgroundColor: AppColors.warning),
        );
      }
    }
  }

  Widget _buildSucursalesSection() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text('Sucursales / Ubicaciones',
                    style: Theme.of(context).textTheme.titleMedium),
              ),
              TextButton.icon(
                onPressed: _showAddSucursalDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Agregar'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_sucursales.isEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline, color: AppColors.textHint),
                title: const Text('Sin sucursales registradas'),
                subtitle: const Text('Agregue ubicaciones para este cliente'),
              ),
            )
          else
            ...(_sucursales.map((s) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.location_on, color: AppColors.secondary),
                    title: Text(s.direccion),
                    subtitle: s.contactoSitio != null ? Text(s.contactoSitio!) : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () => _deleteSucursal(s),
                    ),
                  ),
                ))),
        ],
      );

  Future<void> _showAddSucursalDialog() async {
    _sucursalDireccionController.clear();
    _sucursalContactoController.clear();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nueva Sucursal'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _sucursalDireccionController,
              decoration: const InputDecoration(labelText: 'Direccion *'),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _sucursalContactoController,
              decoration: const InputDecoration(labelText: 'Contacto (opcional)'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Guardar')),
        ],
      ),
    );

    if (saved == true && _sucursalDireccionController.text.trim().isNotEmpty) {
      final repo = ref.read(sucursalesRepositoryProvider);
      await repo.create(SucursalEntity(
        clienteId: widget.cliente!.id!,
        direccion: _sucursalDireccionController.text.trim(),
        contactoSitio: _sucursalContactoController.text.trim().isEmpty
            ? null : _sucursalContactoController.text.trim(),
      ));
      await _loadSucursales();
    }
  }

  Future<void> _deleteSucursal(SucursalEntity sucursal) async {
    if (sucursal.id == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar Sucursal'),
        content: Text('Desea eliminar "${sucursal.direccion}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Eliminar')),
        ],
      ),
    );
    if (confirmed == true) {
      final repo = ref.read(sucursalesRepositoryProvider);
      await repo.delete(sucursal.id!);
      await _loadSucursales();
    }
  }
}
