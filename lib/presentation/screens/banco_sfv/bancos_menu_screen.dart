import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class BancosMenuScreen extends StatelessWidget {
  const BancosMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bancos')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildCard(
            context,
            icon: Icons.construction,
            title: 'Banco de Actividades',
            subtitle: 'Actividades predefinidas para informes',
            color: AppColors.warning,
            route: '/actividades',
          ),
          _buildCard(
            context,
            icon: Icons.checklist,
            title: 'Banco de Preguntas',
            subtitle: 'Preguntas de inspeccion',
            color: AppColors.tertiary,
            route: '/preguntas',
          ),
          _buildCard(
            context,
            icon: Icons.solar_power,
            title: 'Banco Evidencias SFV',
            subtitle: 'Evidencias fotograficas para Inspeccion SFV',
            color: AppColors.tertiary,
            route: '/banco-evidencias',
          ),
          _buildCard(
            context,
            icon: Icons.electrical_services,
            title: 'Banco Cargas SFV',
            subtitle: 'Cargas a respaldar para Inspeccion SFV',
            color: AppColors.info,
            route: '/banco-cargas',
          ),
          _buildCard(
            context,
            icon: Icons.engineering,
            title: 'Banco Inspeccion SFV',
            subtitle: 'Campos de inspeccion tecnica SFV',
            color: AppColors.secondary,
            route: '/banco-inspeccion',
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String route,
  }) =>
      Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.15),
            child: Icon(icon, color: color),
          ),
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          onTap: () => Navigator.pushNamed(context, route),
        ),
      );
}
