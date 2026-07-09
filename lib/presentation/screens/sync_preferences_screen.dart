import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../injection/dependency_injection.dart';
import '../../data/datasources/local/servitec_database.dart';
import '../../data/repositories/config_repository.dart';

class SyncPreferencesScreen extends ConsumerStatefulWidget {
  const SyncPreferencesScreen({super.key});

  @override
  ConsumerState<SyncPreferencesScreen> createState() => _SyncPreferencesScreenState();
}

class _SyncPreferencesScreenState extends ConsumerState<SyncPreferencesScreen> {
  final _urlController = TextEditingController();
  final _tokenController = TextEditingController();
  bool _isTesting = false;
  bool _testSuccess = false;
  bool _testDone = false;
  bool _syncClientes = true;
  bool _syncActividades = true;
  bool _syncDatosEmpresa = true;
  bool _syncBancoPreguntas = true;
  bool _syncInformesTexto = false;
  bool _syncInformesFotos = false;
  bool _verInformesEquipo = true;
  bool _syncSoloWifi = false;
  int _intervalo = 15;
  bool _isSaving = false;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  @override
  void dispose() {
    _urlController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  Future<void> _loadPrefs() async {
    final db = ref.read(databaseProvider);
    final deviceId = AppConstants.appPackageId;
    final prefs = await db.syncPreferencesDao.getByDeviceId(deviceId);

    final savedUrl = await ref.read(secureStorageProvider).read(key: AppConstants.keyTursoUrl) ?? '';
    final savedToken = await ref.read(secureStorageProvider).read(key: AppConstants.keyTursoToken) ?? '';
    _urlController.text = savedUrl;
    _tokenController.text = savedToken;

    if (prefs != null && mounted) {
      setState(() {
        _syncClientes = prefs.syncClientes;
        _syncActividades = prefs.syncActividades;
        _syncDatosEmpresa = prefs.syncDatosEmpresa;
        _syncBancoPreguntas = prefs.syncBancoPreguntas;
        _syncInformesTexto = prefs.syncInformesTexto;
        _syncInformesFotos = prefs.syncInformesFotos;
        _verInformesEquipo = prefs.verInformesEquipo;
        _syncSoloWifi = prefs.syncSoloWifi;
        _intervalo = prefs.intervaloSyncMinutos;
        _loaded = true;
      });
    } else if (mounted) {
      setState(() => _loaded = true);
    }
  }

  Future<void> _save() async {
    setState(() => _isSaving = true);
    try {
      final url = _urlController.text.trim();
      final token = _tokenController.text.trim();

      if (url.isNotEmpty && token.isNotEmpty) {
        final repo = ref.read(configRepositoryProvider);
        await repo.saveConfig(url, token);
      }

      final db = ref.read(databaseProvider);
      final deviceId = AppConstants.appPackageId;
      final existing = await db.syncPreferencesDao.getByDeviceId(deviceId);

      if (existing != null) {
        await db.syncPreferencesDao.updatePreferences(existing.copyWith(
          syncClientes: _syncClientes,
          syncActividades: _syncActividades,
          syncDatosEmpresa: _syncDatosEmpresa,
          syncBancoPreguntas: _syncBancoPreguntas,
          syncInformesTexto: _syncInformesTexto,
          syncInformesFotos: _syncInformesFotos,
          verInformesEquipo: _verInformesEquipo,
          syncSoloWifi: _syncSoloWifi,
          intervaloSyncMinutos: _intervalo,
          updatedAt: DateTime.now().toIso8601String(),
        ));
      } else {
        await db.syncPreferencesDao.insertPreferences(
          SyncPreferencesCompanion.insert(
            deviceId: deviceId,
            syncClientes: Value(_syncClientes),
            syncActividades: Value(_syncActividades),
            syncDatosEmpresa: Value(_syncDatosEmpresa),
            syncBancoPreguntas: Value(_syncBancoPreguntas),
            syncInformesTexto: Value(_syncInformesTexto),
            syncInformesFotos: Value(_syncInformesFotos),
            verInformesEquipo: Value(_verInformesEquipo),
            syncSoloWifi: Value(_syncSoloWifi),
            intervaloSyncMinutos: Value(_intervalo),
          ),
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Preferencias guardadas'), backgroundColor: AppColors.success),
        );
        Navigator.pop(context);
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

  Future<void> _testTursoConnection() async {
    final url = _urlController.text.trim();
    final token = _tokenController.text.trim();
    if (url.isEmpty || token.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingrese URL y token primero'), backgroundColor: AppColors.warning),
      );
      return;
    }
    setState(() {
      _isTesting = true;
      _testDone = false;
    });
    try {
      final repo = ref.read(configRepositoryProvider);
      final success = await repo.saveConfig(url, token);
      if (mounted) {
        setState(() {
          _isTesting = false;
          _testSuccess = success;
          _testDone = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isTesting = false;
          _testSuccess = false;
          _testDone = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferencias de Sincronizacion')),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildSection('Conexion Turso', [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: TextFormField(
                        controller: _urlController,
                        decoration: const InputDecoration(
                          labelText: 'URL de Turso',
                          hintText: 'libsql://su-base.turso.io',
                          prefixIcon: Icon(Icons.link),
                          isDense: true,
                        ),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      child: TextFormField(
                        controller: _tokenController,
                        decoration: const InputDecoration(
                          labelText: 'Token de API',
                          hintText: 'eyJhbGciOi...',
                          prefixIcon: Icon(Icons.vpn_key),
                          isDense: true,
                        ),
                        obscureText: true,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _isTesting ? null : _testTursoConnection,
                              icon: _isTesting
                                  ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                                  : const Icon(Icons.wifi_protected_setup, size: 18),
                              label: const Text('Probar Conexion', style: TextStyle(fontSize: 13)),
                            ),
                          ),
                          if (_testDone) ...[
                            const SizedBox(width: 8),
                            Icon(_testSuccess ? Icons.check_circle : Icons.error,
                                color: _testSuccess ? AppColors.success : AppColors.error, size: 22),
                          ],
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Datos Maestros', [
                    _buildSwitch('Clientes y Sucursales', _syncClientes, (v) => setState(() => _syncClientes = v)),
                    _buildSwitch('Banco de Actividades', _syncActividades, (v) => setState(() => _syncActividades = v)),
                    _buildSwitch('Datos de Empresa', _syncDatosEmpresa, (v) => setState(() => _syncDatosEmpresa = v)),
                    _buildSwitch('Banco de Preguntas', _syncBancoPreguntas, (v) => setState(() => _syncBancoPreguntas = v)),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Respaldo en Nube (Opcional)', [
                    _buildSwitch(
                      'Respaldar texto de informes (JSON)',
                      _syncInformesTexto,
                      (v) => setState(() => _syncInformesTexto = v),
                      subtitle: 'Metadatos y observaciones se suben a Turso',
                    ),
                    _buildSwitch(
                      'Subir fotos a la nube',
                      _syncInformesFotos,
                      (v) => setState(() => _syncInformesFotos = v),
                      subtitle: 'Requiere WiFi',
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Informes del Equipo', [
                    _buildSwitch(
                      'Ver informes de otros tecnicos',
                      _verInformesEquipo,
                      (v) => setState(() => _verInformesEquipo = v),
                      subtitle: 'Descarga informes de otros (solo texto)',
                    ),
                  ]),
                  const SizedBox(height: 16),
                  _buildSection('Configuracion de Red', [
                    _buildSwitch('Solo sincronizar con WiFi', _syncSoloWifi, (v) => setState(() => _syncSoloWifi = v)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Row(
                        children: [
                          const Text('Intervalo de sync:'),
                          const SizedBox(width: 16),
                          DropdownButton<int>(
                            value: _intervalo,
                            items: const [
                              DropdownMenuItem(value: 5, child: Text('5 min')),
                              DropdownMenuItem(value: 15, child: Text('15 min')),
                              DropdownMenuItem(value: 30, child: Text('30 min')),
                              DropdownMenuItem(value: 60, child: Text('1 hora')),
                            ],
                            onChanged: (v) => setState(() => _intervalo = v ?? 15),
                          ),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _isSaving ? null : _save,
                    icon: _isSaving
                        ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.save),
                    label: const Text('Guardar Preferencias'),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const Divider(),
              ...children,
            ],
          ),
        ),
      );

  Widget _buildSwitch(String title, bool value, ValueChanged<bool> onChanged, {String? subtitle}) {
    return SwitchListTile(
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
      value: value,
      onChanged: onChanged,
    );
  }
}
