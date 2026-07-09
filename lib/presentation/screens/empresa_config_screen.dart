import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive_helper.dart';
import '../../domain/entities/entities.dart';
import '../../data/repositories/empresa_config_repository.dart';

class EmpresaConfigScreen extends ConsumerStatefulWidget {
  const EmpresaConfigScreen({super.key});

  @override
  ConsumerState<EmpresaConfigScreen> createState() => _EmpresaConfigScreenState();
}

class _ThemeInfo {
  final String name;
  final String primary;
  final String secondary;
  final List<Color> colors;
  const _ThemeInfo({
    required this.name,
    required this.primary,
    required this.secondary,
    required this.colors,
  });
}

class _EmpresaConfigScreenState extends ConsumerState<EmpresaConfigScreen> {
  final _formKey = GlobalKey<FormState>();
  final _razonSocialController = TextEditingController();
  final _rucController = TextEditingController();
  final _direccionController = TextEditingController();
  final _telefonoPrincipalController = TextEditingController();
  final _telefonoSecundarioController = TextEditingController();
  final _emailController = TextEditingController();
  final _sitioWebController = TextEditingController();
  final _representanteController = TextEditingController();
  final _firmaNombreController = TextEditingController();
  final _firmaCargoController = TextEditingController();
  final _emailReportesController = TextEditingController();
  final _colorPrimarioController = TextEditingController();
  final _colorSecundarioController = TextEditingController();
  final _footerTextoController = TextEditingController();

  String? _logoLocalPath;
  String? _footerImagenPath;
  bool _footerActivo = true;
  bool _textoSuave = true;
  bool _validarDocumentos = true;

  bool _isLoading = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final repo = ref.read(empresaConfigRepositoryProvider);
    final config = await repo.getConfig();
    if (config != null && mounted) {
      _razonSocialController.text = config.razonSocial;
      _rucController.text = config.rucEmpresa;
      _direccionController.text = config.direccionFiscal;
      _telefonoPrincipalController.text = config.telefonoPrincipal ?? '';
      _telefonoSecundarioController.text = config.telefonoSecundario ?? '';
      _emailController.text = config.emailCorporativo ?? '';
      _sitioWebController.text = config.sitioWeb ?? '';
      _representanteController.text = config.representanteLegal ?? '';
      _firmaNombreController.text = config.firmaAutorizadaNombre ?? '';
      _firmaCargoController.text = config.firmaAutorizadaCargo ?? '';
      _emailReportesController.text = config.emailSalidaReportes ?? '';
      _colorPrimarioController.text = config.colorPrimario ?? '';
      _colorSecundarioController.text = config.colorSecundario ?? '';
      _footerTextoController.text = config.footerTexto ?? '';
      _logoLocalPath = config.logoLocalPath;
      _footerImagenPath = config.footerImagenPath;
      _footerActivo = config.footerActivo;
      _textoSuave = config.textoSuave;
      _validarDocumentos = config.validarDocumentos;
    }
    if (mounted) setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _razonSocialController.dispose();
    _rucController.dispose();
    _direccionController.dispose();
    _telefonoPrincipalController.dispose();
    _telefonoSecundarioController.dispose();
    _emailController.dispose();
    _sitioWebController.dispose();
    _representanteController.dispose();
    _firmaNombreController.dispose();
    _firmaCargoController.dispose();
    _emailReportesController.dispose();
    _colorPrimarioController.dispose();
    _colorSecundarioController.dispose();
    _footerTextoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Datos de Empresa')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: ResponsiveHelper.maxFormWidth(context),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSection('Informacion General', [
                        TextFormField(
                          controller: _razonSocialController,
                          decoration: const InputDecoration(
                            labelText: 'Razon Social *',
                            prefixIcon: Icon(Icons.business),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _rucController,
                          decoration: const InputDecoration(
                            labelText: 'RUC *',
                            prefixIcon: Icon(Icons.badge),
                          ),
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _direccionController,
                          decoration: const InputDecoration(
                            labelText: 'Direccion Fiscal *',
                            prefixIcon: Icon(Icons.location_on),
                          ),
                          maxLines: 2,
                          validator: (v) => (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _buildSection('Contacto', [
                        TextFormField(
                          controller: _telefonoPrincipalController,
                          decoration: const InputDecoration(
                            labelText: 'Telefono Principal',
                            prefixIcon: Icon(Icons.phone),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _telefonoSecundarioController,
                          decoration: const InputDecoration(
                            labelText: 'Telefono Secundario',
                            prefixIcon: Icon(Icons.phone_forwarded),
                          ),
                          keyboardType: TextInputType.phone,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: 'Email Corporativo',
                            prefixIcon: Icon(Icons.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _sitioWebController,
                          decoration: const InputDecoration(
                            labelText: 'Sitio Web',
                            prefixIcon: Icon(Icons.language),
                          ),
                          keyboardType: TextInputType.url,
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _buildSection('Representacion Legal', [
                        TextFormField(
                          controller: _representanteController,
                          decoration: const InputDecoration(
                            labelText: 'Representante Legal',
                            prefixIcon: Icon(Icons.person),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _firmaNombreController,
                          decoration: const InputDecoration(
                            labelText: 'Firma Autorizada - Nombre',
                            prefixIcon: Icon(Icons.edit_note),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _firmaCargoController,
                          decoration: const InputDecoration(
                            labelText: 'Firma Autorizada - Cargo',
                            prefixIcon: Icon(Icons.work),
                          ),
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _buildSection('Reportes', [
                        TextFormField(
                          controller: _emailReportesController,
                          decoration: const InputDecoration(
                            labelText: 'Email de Salida de Reportes',
                            prefixIcon: Icon(Icons.send),
                          ),
                          keyboardType: TextInputType.emailAddress,
                        ),
                      ]),
                      const SizedBox(height: 24),
                      _buildSection('Personalizacion del Informe', [
                        _buildLogoPicker(),
                        const SizedBox(height: 16),
                        const Text('Tema del Informe', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        _buildThemeSelector(),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _colorPrimarioController,
                          decoration: InputDecoration(
                            labelText: 'Color Primario',
                            prefixIcon: Container(
                              width: 24, height: 24, margin: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _parseHexColor(_colorPrimarioController.text),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: AppColors.textHint.withValues(alpha: 0.3)),
                              ),
                            ),
                          ),
                          maxLength: 7,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _colorSecundarioController,
                          decoration: InputDecoration(
                            labelText: 'Color Secundario',
                            prefixIcon: Container(
                              width: 24, height: 24, margin: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: _parseHexColor(_colorSecundarioController.text),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(color: AppColors.textHint.withValues(alpha: 0.3)),
                              ),
                            ),
                          ),
                          maxLength: 7,
                        ),
                        const SizedBox(height: 16),
                        const Text('Footer del Informe',
                            style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          title: const Text('Activar footer personalizado'),
                          value: _footerActivo,
                          onChanged: (v) => setState(() => _footerActivo = v),
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        if (_footerActivo) ...[
                          TextFormField(
                            controller: _footerTextoController,
                            decoration: const InputDecoration(
                              labelText: 'Texto del footer',
                              prefixIcon: Icon(Icons.text_fields),
                            ),
                            maxLines: 2,
                          ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          title: const Text('Texto suave (tonos grises para lectura profesional)'),
                          subtitle: const Text('Aplica al reporte PDF'),
                          value: _textoSuave,
                          onChanged: (v) => setState(() => _textoSuave = v),
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        SwitchListTile(
                          title: const Text('Validar documentos (RUC, Cedula, Pasaporte)'),
                          subtitle: const Text('Desactivar si necesita ingresar documentos sin validacion'),
                          value: _validarDocumentos,
                          onChanged: (v) => setState(() => _validarDocumentos = v),
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 12),
                          _buildFooterImagePicker(),
                        ],
                      ]),
                      const SizedBox(height: 32),
                      ElevatedButton.icon(
                        onPressed: _isSaving ? null : _save,
                        icon: _isSaving
                            ? const SizedBox(
                                width: 16, height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2))
                            : const Icon(Icons.save),
                        label: const Text('Guardar Configuracion'),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildLogoPicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Logo de la Empresa', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        if (_logoLocalPath != null)
          Container(
            width: 120,
            height: 60,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.textHint.withValues(alpha: 0.3)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.file(File(_logoLocalPath!), fit: BoxFit.contain),
            ),
          ),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: _pickLogo,
              icon: const Icon(Icons.image, size: 18),
              label: Text(_logoLocalPath != null ? 'Cambiar Logo' : 'Seleccionar Logo'),
            ),
            if (_logoLocalPath != null) ...[
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => setState(() => _logoLocalPath = null),
                icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                label: const Text('Quitar', style: TextStyle(color: AppColors.error)),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildFooterImagePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Imagen del footer', style: TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        if (_footerImagenPath != null)
          Container(
            width: double.maxFinite,
            height: 50,
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.textHint.withValues(alpha: 0.3)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.file(File(_footerImagenPath!), fit: BoxFit.contain),
            ),
          ),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: _pickFooterImage,
              icon: const Icon(Icons.image, size: 18),
              label: Text(_footerImagenPath != null ? 'Cambiar' : 'Seleccionar Imagen'),
            ),
            if (_footerImagenPath != null) ...[
              const SizedBox(width: 8),
              TextButton.icon(
                onPressed: () => setState(() => _footerImagenPath = null),
                icon: const Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                label: const Text('Quitar', style: TextStyle(color: AppColors.error)),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Future<void> _pickLogo() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, maxWidth: 400);
    if (picked != null) {
      final savedPath = await _saveImagePermanently(picked.path, 'empresa_logo');
      if (savedPath != null) setState(() => _logoLocalPath = savedPath);
    }
  }

  Future<void> _pickFooterImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, maxWidth: 800);
    if (picked != null) {
      final savedPath = await _saveImagePermanently(picked.path, 'empresa_footer');
      if (savedPath != null) setState(() => _footerImagenPath = savedPath);
    }
  }

  Future<String?> _saveImagePermanently(String sourcePath, String prefix) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final imgDir = Directory(p.join(dir.path, 'images'));
      if (!await imgDir.exists()) await imgDir.create(recursive: true);
      final ext = p.extension(sourcePath);
      final destPath = p.join(imgDir.path, '${prefix}_${DateTime.now().millisecondsSinceEpoch}$ext');
      await File(sourcePath).copy(destPath);
      return destPath;
    } catch (_) {
      return null;
    }
  }

  Color _parseHexColor(String hex) {
    if (hex.isEmpty) return Colors.transparent;
    try {
      final cleaned = hex.replaceFirst('#', '');
      if (cleaned.length == 6) {
        return Color(int.parse('FF$cleaned', radix: 16));
      }
    } catch (_) {}
    return Colors.transparent;
  }

  static const _themes = [
    _ThemeInfo(
      name: 'Azul Corporativo',
      primary: '#1565C0',
      secondary: '#E3F2FD',
      colors: [Color(0xFF1565C0), Color(0xFF0D47A1), Color(0xFFE3F2FD)],
    ),
    _ThemeInfo(
      name: 'Verde Profesional',
      primary: '#2E7D32',
      secondary: '#E8F5E9',
      colors: [Color(0xFF2E7D32), Color(0xFF1B5E20), Color(0xFFE8F5E9)],
    ),
    _ThemeInfo(
      name: 'Naranja Corporativo',
      primary: '#E65100',
      secondary: '#FFF3E0',
      colors: [Color(0xFFE65100), Color(0xFFBF360C), Color(0xFFFFF3E0)],
    ),
    _ThemeInfo(
      name: 'Burdeos Elegante',
      primary: '#7B1FA2',
      secondary: '#F3E5F5',
      colors: [Color(0xFF7B1FA2), Color(0xFF4A148C), Color(0xFFF3E5F5)],
    ),
    _ThemeInfo(
      name: 'Gris Minimalista',
      primary: '#37474F',
      secondary: '#ECEFF1',
      colors: [Color(0xFF37474F), Color(0xFF263238), Color(0xFFECEFF1)],
    ),
  ];

  Widget _buildThemeSelector() {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _themes.map((theme) {
        final isSelected = _colorPrimarioController.text == theme.primary;
        return GestureDetector(
          onTap: () {
            _colorPrimarioController.text = theme.primary;
            _colorSecundarioController.text = theme.secondary;
            setState(() {});
          },
          child: Container(
            width: 150,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? _parseHexColor(theme.primary) : AppColors.textHint.withValues(alpha: 0.3),
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: theme.colors.map((c) => Container(
                    width: 24, height: 24,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: c,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  )).toList(),
                ),
                const SizedBox(height: 8),
                Text(theme.name, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600,
                    color: isSelected ? _parseHexColor(theme.primary) : AppColors.textPrimary)),
                if (isSelected)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Icon(Icons.check_circle, size: 16, color: _parseHexColor(theme.primary)),
                  ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSection(String title, List<Widget> children) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        ],
      );

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      final repo = ref.read(empresaConfigRepositoryProvider);
      final config = EmpresaConfigEntity(
        idGlobal: null,
        razonSocial: _razonSocialController.text.trim(),
        rucEmpresa: _rucController.text.trim(),
        direccionFiscal: _direccionController.text.trim(),
        telefonoPrincipal: _telefonoPrincipalController.text.trim().isEmpty
            ? null : _telefonoPrincipalController.text.trim(),
        telefonoSecundario: _telefonoSecundarioController.text.trim().isEmpty
            ? null : _telefonoSecundarioController.text.trim(),
        emailCorporativo: _emailController.text.trim().isEmpty
            ? null : _emailController.text.trim(),
        sitioWeb: _sitioWebController.text.trim().isEmpty
            ? null : _sitioWebController.text.trim(),
        representanteLegal: _representanteController.text.trim().isEmpty
            ? null : _representanteController.text.trim(),
        firmaAutorizadaNombre: _firmaNombreController.text.trim().isEmpty
            ? null : _firmaNombreController.text.trim(),
        firmaAutorizadaCargo: _firmaCargoController.text.trim().isEmpty
            ? null : _firmaCargoController.text.trim(),
        emailSalidaReportes: _emailReportesController.text.trim().isEmpty
            ? null : _emailReportesController.text.trim(),
        logoLocalPath: _logoLocalPath,
        colorPrimario: _colorPrimarioController.text.trim().isEmpty
            ? null : _colorPrimarioController.text.trim(),
        colorSecundario: _colorSecundarioController.text.trim().isEmpty
            ? null : _colorSecundarioController.text.trim(),
        footerTexto: _footerTextoController.text.trim().isEmpty
            ? null : _footerTextoController.text.trim(),
        footerImagenPath: _footerImagenPath,
        footerActivo: _footerActivo,
        textoSuave: _textoSuave,
        validarDocumentos: _validarDocumentos,
      );
      await repo.save(config);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Configuracion guardada'),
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
}
