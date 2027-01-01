import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:khizana/screens/auth/doors_splash_screen.dart';
import 'package:khizana/theme/app_theme.dart';

void main() {
  testWidgets(
      'BoutiqueDoorsSplash opens 3D doors on tap, shows login, and unrolls scroll',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const BoutiqueDoorsSplash(),
      ),
    );

    expect(find.text('Touchez les portes pour entrer'), findsOneWidget);

    // Tap to turn key and swing 3D doors open.
    await tester.tap(find.text('Touchez les portes pour entrer'));
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Bienvenue'), findsOneWidget);
    expect(find.text('Entrer dans la boutique'), findsOneWidget);

    // Open register Victorian scroll modal.
    await tester.tap(find.text('Créer un compte · Dérouler le parchemin'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Registre Privé'), findsOneWidget);
    expect(find.text('Sceller l\'inscription'), findsOneWidget);

    // Close the scroll modal.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();

    expect(find.text('Registre Privé'), findsNothing);

    // Open reset password Victorian scroll modal.
    await tester.tap(find.text('Mot de passe oublié ?'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('Clé Oubliée'), findsOneWidget);
    expect(find.text('Envoyer le lien'), findsOneWidget);
  });
}
