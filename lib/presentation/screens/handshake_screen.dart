import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/responsive_helper.dart';
import '../../data/repositories/config_repository.dart';
import '../../injection/dependency_injection.dart';
import 'login_screen.dart';

class HandshakeScreen extends ConsumerStatefulWidget {
  const HandshakeScreen({super.key});

  @override
  ConsumerState<HandshakeScreen> createState() => _HandshakeScreenState();
}

class _HandshakeScreenState extends ConsumerState<HandshakeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _urlController = TextEditingController();
  final _tokenController = TextEditingController();
  bool _isTesting = false;
  bool _isSaving = false;
  bool _isSyncing = false;
  bool _configSaved = false;
  String? _testResult;
  bool? _testSuccess;

  @override
  void dispose() {
    _urlController.dispose();
    _tokenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLandscape = context.isLandscape;
    final isTablet = context.isTablet;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gradientStart, AppColors.gradientEnd],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(context.isTablet ? 48 : 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: ResponsiveHelper.maxFormWidth(context),
                ),
                child: isLandscape
                    ? _buildLandscapeLayout(isTablet)
                    : _buildPortraitLayout(isTablet),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPortraitLayout(bool isTablet) => Card(
        elevation: 8,
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 40 : 24),
          child: _buildFormContent(isTablet),
        ),
      );

  Widget _buildLandscapeLayout(bool isTablet) => Row(
        children: [
          Expanded(
            flex: 2,
            child: _buildHeader(isTablet),
          ),
          Expanded(
            flex: 3,
            child: Card(
              elevation: 8,
              child: Padding(
                padding: EdgeInsets.all(isTablet ? 32 : 20),
                child: _buildFormContent(isTablet),
              ),
            ),
          ),
        ],
      );

  Widget _buildHeader(bool isTablet) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.engineering,
            size: isTablet ? 80 : 60,
            color: Colors.white,
          ),
          const SizedBox(height: 16),
          Text(
            AppConstants.appName,
            style: TextStyle(
              fontSize: isTablet ? 36 : 28,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Configuracion Inicial',
            style: TextStyle(
              fontSize: isTablet ? 18 : 14,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
        ],
      );

  Widget _buildFormContent(bool isTablet) => Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.cloud_outlined,
              size: isTablet ? 56 : 40,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            Text(
              'Conectar con Turso',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Ingrese las credenciales de su base de datos Turso',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'URL de Turso',
                hintText: 'libsql://su-base.turso.io',
                prefixIcon: Icon(Icons.link),
              ),
              enabled: !_configSaved,
              validator: (v) {
                if (v == null || v.isEmpty) return 'URL obligatoria';
                if (!v.startsWith('libsql://') &&
                    !v.startsWith('https://') &&
                    !v.startsWith('http://')) {
                  return 'Debe iniciar con libsql://';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _tokenController,
              decoration: const InputDecoration(
                labelText: 'Token de API',
                hintText: 'eyJhbGciOi...',
                prefixIcon: Icon(Icons.vpn_key),
              ),
              enabled: !_configSaved,
              obscureText: true,
              maxLines: 1,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Token obligatorio';
                if (v.trim().length < 10) return 'Token invalido';
                return null;
              },
            ),
            const SizedBox(height: 24),
            if (_testResult != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _testSuccess == true
                      ? AppColors.successContainer
                      : AppColors.errorContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      _testSuccess == true ? Icons.check_circle : Icons.error,
                      color: _testSuccess == true
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        _testResult!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (!_configSaved) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isTesting ? null : _testConnection,
                      icon: _isTesting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.wifi_protected_setup),
                      label: const Text('Probar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isSaving ? null : _saveConfig,
                      icon: _isSaving
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.save),
                      label: const Text('Guardar'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextButton.icon(
                onPressed: () => _skipConfig(),
                icon: const Icon(Icons.skip_next),
                label: const Text('Saltar configuracion (usar sin conexion)'),
                style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
              ),
            ],
            if (_configSaved) ...[
              ElevatedButton.icon(
                onPressed: _isSyncing ? null : _syncNow,
                icon: _isSyncing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                ),
                label: const Text('Sincronizar datos iniciales'),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                },
                icon: const Icon(Icons.arrow_forward),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.success,
                  foregroundColor: Colors.white,
                ),
                label: const Text('Continuar al inicio de sesion'),
              ),
            ],
          ],
        ),
      );

  Future<void> _testConnection() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isTesting = true;
      _testResult = null;
    });

    try {
      final repo = ref.read(configRepositoryProvider);
      await repo.saveConfig(_urlController.text.trim(), _tokenController.text.trim());
      // saveConfig now saves, tests, and returns success
      final success = await repo.testConnection();

      setState(() {
        _isTesting = false;
        _testSuccess = success;
        _testResult = success
            ? 'Conexion exitosa con Turso'
            : 'No se pudo conectar. Verifique URL y token.';
      });
    } catch (e) {
      setState(() {
        _isTesting = false;
        _testSuccess = false;
        _testResult = 'Error: $e';
      });
    }
  }

  Future<void> _saveConfig() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
      _testResult = null;
    });

    try {
      final repo = ref.read(configRepositoryProvider);
      final success = await repo.saveConfig(
        _urlController.text.trim(),
        _tokenController.text.trim(),
      );

      if (mounted) {
        if (success) {
          ref.invalidate(isConfiguredProvider);
          setState(() {
            _configSaved = true;
            _testSuccess = true;
            _testResult = 'Conexion exitosa con Turso';
          });
        } else {
          setState(() {
            _testSuccess = false;
            _testResult = 'No se pudo conectar. Verifique URL y token.';
          });
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _testSuccess = false;
          _testResult = 'Error: $e';
        });
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _syncNow() async {
    setState(() => _isSyncing = true);

    try {
      final syncService = ref.read(syncServiceProvider);
      final result = await syncService.syncAll();

      if (!mounted) return;

      if (result.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sincronizacion completada: ${result.totalDownloaded} registros descargados'),
            backgroundColor: AppColors.success,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error de sincronizacion: ${result.error}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error de sincronizacion: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSyncing = false);
    }
  }

  void _skipConfig() async {
    final storage = ref.read(secureStorageProvider);
    await storage.write(key: AppConstants.keyIsConfigured, value: 'skipped');
    if (mounted) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }
}
