import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acerca de')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(context),
              const SizedBox(height: 32),
              _buildSection(
                context,
                title: 'ServiTec',
                body:
                    'Aplicacion offline-first para tecnicos de campo. Permite crear informes tecnicos de inspecciones electricas y sistemas fotovoltaicos en formato PDF profesional.\n\n'
                    'Modos de trabajo:\n'
                    '- 100% offline con SQLite local\n'
                    '- Sincronizacion con Turso (libSQL) cuando hay internet\n\n'
                    'Caracteristicas principales:\n'
                    '- Dos plantillas: Levantamiento e Inspeccion SFV\n'
                    '- Validacion de documentos ecuatorianos (RUC 3 tipos, Cedula, Pasaporte)\n'
                    '- Fotos, firmas digitales, hallazgos, conclusiones\n'
                    '- 5 temas de color + personalizacion del informe\n'
                    '- Logo, footer publicitario, texto suave configurable\n'
                    '- 39 campos de inspeccion SFV + 31 actividades + 17 preguntas\n'
                    '- Sincronizacion bidireccional con equipo de trabajo',
              ),
              const SizedBox(height: 24),
              _buildSection(
                context,
                title: 'Desarrollador',
                body:
                    'CodevNexus.tech\n\n'
                    'Desarrollado por Jose Luis Mejia Pluas.\n'
                    'Soluciones de software empresarial a medida.',
              ),
              const SizedBox(height: 24),
              _buildContactCard(context),
              const SizedBox(height: 24),
              _buildLicenseCard(context),
              const SizedBox(height: 24),
              Text(
                '(c) 2026 CodevNexus.tech - Todos los derechos reservados.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/icons/icons.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          AppConstants.appName,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          'v${AppConstants.appVersion} · Schema v9',
          style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required String body}) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(body, style: const TextStyle(fontSize: 14, height: 1.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contacto',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            _buildContactRow(
              icon: Icons.language,
              label: 'Sitio web',
              value: 'https://codevnexus.tech',
              onTap: () => _launchUrl('https://codevnexus.tech'),
            ),
            const SizedBox(height: 8),
            _buildContactRow(
              icon: Icons.email,
              label: 'Email',
              value: 'jmejia@codevnexus.tech',
              onTap: () => _launchUrl('mailto:jmejia@codevnexus.tech'),
            ),
            const SizedBox(height: 8),
            _buildContactRow(
              icon: Icons.phone,
              label: 'Telefono',
              value: '+593 96 960 7521',
              onTap: () => _launchUrl('tel:+593969607521'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
              ],
            ),
            const Spacer(),
            const Icon(Icons.open_in_new, size: 16, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenseCard(BuildContext context) {
    return Card(
      color: AppColors.warning.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.gavel, size: 20, color: AppColors.warning),
                const SizedBox(width: 8),
                Text(
                  'Licencia de uso',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.warning,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Se concede derecho de uso personal de esta aplicacion exclusivamente al usuario autorizado, unicamente para su equipo asignado.\n\n'
              'Queda prohibida su copia, distribucion, cesion, instalacion, transferencia o uso en otros equipos sin autorizacion expresa del autor.',
              style: TextStyle(fontSize: 13, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
