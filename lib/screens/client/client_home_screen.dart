import 'package:flutter/material.dart';
import 'package:khizana/services/auth_service.dart';
import 'package:khizana/theme/app_theme.dart';

/// Starter home screen for authenticated clients (`role == 'client'`).
class ClientHomeScreen extends StatelessWidget {
  const ClientHomeScreen({
    super.key,
    required this.userName,
    AuthService? authService,
  }) : _authService = authService;

  final String userName;
  final AuthService? _authService;

  @override
  Widget build(BuildContext context) {
    final authService = _authService ?? AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('KHIZANA'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: AppColors.gold.withValues(alpha: 0.45),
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
                  colors: [AppColors.emerald, AppColors.emeraldDark],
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
                    'Marhaban, $userName',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: AppColors.gold,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Espace Cliente • Location Exclusive de Caftans & Tenues de Cérémonie',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.ivory.withValues(alpha: 0.9),
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Text(
              'Prochainement dans votre salon privé',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: AppColors.emeraldDark,
                  ),
            ),
            const SizedBox(height: 12),
            const _ClientPreviewTile(
              icon: Icons.checkroom_outlined,
              title: 'Dressing Royal',
              subtitle:
                  'Explorez nos caftans et tenues disponibles selon votre date d\'événement.',
            ),
            const SizedBox(height: 12),
            const _ClientPreviewTile(
              icon: Icons.accessibility_new_outlined,
              title: 'Cabine d\'Essayage 2.5D',
              subtitle:
                  'Composez votre tenue complète avec accessoires, bijoux et estimation en DH.',
            ),
            const SizedBox(height: 12),
            const _ClientPreviewTile(
              icon: Icons.event_available_outlined,
              title: 'Rendez-vous en Boutique',
              subtitle:
                  'Réservez votre essayage privé avec blocage automatique 3 jours + 1 jour pressing.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ClientPreviewTile extends StatelessWidget {
  const _ClientPreviewTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        leading: CircleAvatar(
          backgroundColor: AppColors.emerald,
          foregroundColor: AppColors.gold,
          child: Icon(icon),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.emeraldDark,
              ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle),
        ),
      ),
    );
  }
}
