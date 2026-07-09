import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_colors.dart';
import '../../core/utils/responsive_helper.dart';
import '../../data/repositories/auth_repository.dart';
import '../../injection/dependency_injection.dart';

import '../../services/sync_service.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isTablet = context.isTablet;
    final isLandscape = context.isLandscape;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ServiTec'),
        actions: [
          Consumer(
            builder: (ctx, ref, _) {
              final pendingAsync = ref.watch(pendingSyncCountProvider);
              return pendingAsync.when(
                data: (count) => count > 0
                    ? Badge(
                        label: Text('$count'),
                        child: IconButton(
                          icon: const Icon(Icons.sync),
                          onPressed: () => _showSyncDialog(ctx, ref),
                          tooltip: 'Sincronizar ($count pendientes)',
                        ),
                      )
                    : IconButton(
                        icon: const Icon(Icons.sync),
                        onPressed: () => _showSyncDialog(ctx, ref),
                        tooltip: 'Sincronizar',
                      ),
                loading: () => IconButton(
                  icon: const Icon(Icons.sync),
                  onPressed: () => _showSyncDialog(ctx, ref),
                  tooltip: 'Sincronizar',
                ),
                error: (_, _) => IconButton(
                  icon: const Icon(Icons.sync),
                  onPressed: () => _showSyncDialog(ctx, ref),
                  tooltip: 'Sincronizar',
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => _showSettings(context),
            tooltip: 'Configuracion',
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context, ref),
            tooltip: 'Cerrar Sesion',
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(context.isTablet ? 24 : 16),
        child: isTablet && isLandscape
            ? _buildTabletGrid(context)
            : _buildPhoneList(context),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _createInforme(context),
        icon: const Icon(Icons.add),
        label: const Text('Nuevo Informe'),
      ),
    );
  }

  Widget _buildPhoneList(BuildContext context) => ListView(
        children: _menuItems(context),
      );

  Widget _buildTabletGrid(BuildContext context) {
    final cols = ResponsiveHelper.gridColumns(context);
    return GridView.count(
      crossAxisCount: cols,
      childAspectRatio: 1.4,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: _menuItems(context),
    );
  }

  List<Widget> _menuItems(BuildContext context) => [
        _buildMenuCard(
          context,
          icon: Icons.description,
          title: 'Informes Tecnicos',
          subtitle: 'Crear y gestionar informes',
          color: AppColors.primary,
          onTap: () => Navigator.pushNamed(context, '/informes'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.people,
          title: 'Clientes',
          subtitle: 'Gestion de clientes',
          color: AppColors.secondary,
          onTap: () => Navigator.pushNamed(context, '/clientes'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.account_circle,
          title: 'Datos del Tecnico',
          subtitle: 'Configurar datos para reportes',
          color: AppColors.tertiary,
          onTap: () => Navigator.pushNamed(context, '/perfil'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.storage,
          title: 'Bancos',
          subtitle: 'Actividades, Preguntas, Evidencias, Cargas, Inspeccion',
          color: AppColors.warning,
          onTap: () => Navigator.pushNamed(context, '/bancos'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.business,
          title: 'Datos de Empresa',
          subtitle: 'Configuracion corporativa',
          color: AppColors.success,
          onTap: () => Navigator.pushNamed(context, '/empresa'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.menu_book,
          title: 'Manual de Usuario',
          subtitle: 'Guia completa de uso de la app',
          color: AppColors.info,
          onTap: () => Navigator.pushNamed(context, '/manual'),
        ),
        _buildMenuCard(
          context,
          icon: Icons.info_outline,
          title: 'Acerca de',
          subtitle: 'Informacion de la aplicacion',
          color: AppColors.textSecondary,
          onTap: () => Navigator.pushNamed(context, '/about'),
        ),
      ];

  Widget _buildMenuCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) =>
      Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textHint),
              ],
            ),
          ),
        ),
      );

  void _createInforme(BuildContext context) {
    Navigator.pushNamed(context, '/informes/nuevo');
  }

  void _showSyncDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sincronizar'),
        content: const Text('Desea sincronizar con Turso ahora?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              _doSync(context, ref);
            },
            child: const Text('Sincronizar'),
          ),
        ],
      ),
    );
  }

  Future<void> _doSync(BuildContext context, WidgetRef ref) async {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
            SizedBox(width: 16),
            Text('Sincronizando...'),
          ],
        ),
        duration: Duration(seconds: 10),
        backgroundColor: AppColors.info,
      ),
    );

    try {
      final syncService = ref.read(syncServiceProvider);
      final result = await syncService.syncAll();

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).clearSnackBars();
      if (result.success) {
        final errorPart = result.totalErrors > 0 ? ', ${result.totalErrors} errores' : '';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Sync: ${result.totalDownloaded} descargados, ${result.upstreamProcessed} subidos$errorPart'),
            backgroundColor: result.totalErrors > 0 ? AppColors.warning : AppColors.success,
            duration: Duration(seconds: result.upstreamErrorDetails.isEmpty ? 4 : 8),
            action: result.upstreamErrorDetails.isNotEmpty
                ? SnackBarAction(
                    label: 'VER ERRORES',
                    onPressed: () => _showSyncErrors(context, result),
                  )
                : null,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${result.error}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
      ref.invalidate(pendingSyncCountProvider);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  void _showSyncErrors(BuildContext context, SyncResult result) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${result.totalErrors} errores de sincronizacion'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: [
              const Text('Primeros errores:', style: TextStyle(fontWeight: FontWeight.bold)),
              const Divider(),
              ...result.upstreamErrorDetails.map(
                (e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(e, style: const TextStyle(fontSize: 13, fontFamily: 'monospace')),
                ),
              ),
              if (result.upstreamErrors > result.upstreamErrorDetails.length)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text('... y ${result.upstreamErrors - result.upstreamErrorDetails.length} errores mas'),
                ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  void _showSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.sync),
            title: const Text('Preferencias de Sync'),
            onTap: () {
              Navigator.pop(ctx);
              Navigator.pushNamed(context, '/sync-prefs');
            },
          ),
          ListTile(
            leading: const Icon(Icons.cloud),
            title: const Text('Configurar Turso'),
            onTap: () {
              Navigator.pop(ctx);
              Navigator.pushNamed(context, '/handshake');
            },
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Cerrar Sesion'),
        content: const Text('Desea cerrar la sesion actual?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cerrar Sesion'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(authRepositoryProvider).logout();
      ref.invalidate(authRepositoryProvider);
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
      }
    }
  }
}
