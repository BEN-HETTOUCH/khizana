import 'package:flutter/material.dart';
import 'package:khizana/services/auth_service.dart';
import 'package:khizana/theme/app_theme.dart';

/// Starter dashboard screen for boutique staff (`role == 'boutique'`).
class BoutiqueDashboardScreen extends StatelessWidget {
  const BoutiqueDashboardScreen({
    super.key,
    required this.staffName,
    AuthService? authService,
  }) : _authService = authService;

  final String staffName;
  final AuthService? _authService;

  @override
  Widget build(BuildContext context) {
    final authService = _authService ?? AuthService();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.plumDark,
        title: const Text('KHIZANA • BOUTIQUE'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.gold.withValues(alpha: 0.5),
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Se déconnecter',
            icon: const Icon(Icons.logout_rounded),
            onPressed: () => authService.signOut(),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.plum, AppColors.plumDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.gold, width: 1.4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Bonjour, $staffName',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.gold,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Tableau de Bord Boutique • Synchronisation Temps Réel',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.ivory.withValues(alpha: 0.9),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: const [
                Expanded(
                  child: _BoutiqueStatCard(
                    label: 'Essayages\naujourd\'hui',
                    value: '0',
                    icon: Icons.calendar_today_outlined,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _BoutiqueStatCard(
                    label: 'Locations\nactives',
                    value: '0',
                    icon: Icons.checkroom_outlined,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _BoutiqueStatCard(
                    label: 'Retours\nattendus',
                    value: '0',
                    icon: Icons.assignment_return_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Modules Boutique à venir',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.plumDark,
                          ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '• Gestion de l\'inventaire (Disponible, En location, Au pressing)\n'
                      '• État des lieux numérique avec photos et suivi de caution (DH)\n'
                      '• Alertes de retard et statistiques de location',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoutiqueStatCard extends StatelessWidget {
  const _BoutiqueStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        child: Column(
          children: [
            Icon(icon, color: AppColors.plum, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppColors.emeraldDark,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
