import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:khizana/firebase_options.dart';
import 'package:khizana/screens/auth/doors_splash_screen.dart';
import 'package:khizana/screens/boutique/boutique_dashboard_screen.dart';
import 'package:khizana/screens/client/client_home_screen.dart';
import 'package:khizana/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const KhizanaApp());
}

/// Root application widget for KHIZANA.
class KhizanaApp extends StatelessWidget {
  const KhizanaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KHIZANA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const AuthGate(),
    );
  }
}

/// Listens to FirebaseAuth and Firestore `users/{uid}.role` for live role routing.
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, authSnapshot) {
        if (authSnapshot.connectionState == ConnectionState.waiting) {
          return const _LuxuryLoadingScreen();
        }

        final user = authSnapshot.data;
        if (user == null) {
          return const BoutiqueDoorsSplash();
        }

        return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, roleSnapshot) {
            if (roleSnapshot.connectionState == ConnectionState.waiting) {
              return const _LuxuryLoadingScreen();
            }

            if (roleSnapshot.hasError) {
              return _RoleErrorScreen(
                message:
                    'Impossible de vérifier votre profil boutique. Veuillez réessayer.',
                onSignOut: () => FirebaseAuth.instance.signOut(),
              );
            }

            final data = roleSnapshot.data?.data();
            if (data == null) {
              return _RoleErrorScreen(
                message:
                    'Profil en cours de préparation ou introuvable. Si le problème persiste, reconnectez-vous.',
                onSignOut: () => FirebaseAuth.instance.signOut(),
              );
            }

            final role = (data['role'] as String?)?.toLowerCase();
            final name = (data['name'] as String?)?.trim();
            final displayName = (name != null && name.isNotEmpty)
                ? name
                : (user.displayName ?? 'Invité(e)');

            if (role == 'boutique') {
              return BoutiqueDashboardScreen(staffName: displayName);
            }

            return ClientHomeScreen(userName: displayName);
          },
        );
      },
    );
  }
}

class _LuxuryLoadingScreen extends StatelessWidget {
  const _LuxuryLoadingScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo.png',
              height: 68,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 20),
            const CircularProgressIndicator(
              color: AppColors.gold,
              strokeWidth: 2.2,
            ),
          ],
        ),
      ),
    );
  }
}

class _RoleErrorScreen extends StatelessWidget {
  const _RoleErrorScreen({
    required this.message,
    required this.onSignOut,
  });

  final String message;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.info_outline,
                color: AppColors.gold,
                size: 44,
              ),
              const SizedBox(height: 14),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.ivory, fontSize: 15),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: onSignOut,
                child: const Text('Retour à la réception'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
