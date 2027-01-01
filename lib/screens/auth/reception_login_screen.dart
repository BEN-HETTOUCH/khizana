import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khizana/services/auth_service.dart';
import 'package:khizana/theme/app_theme.dart';
import 'package:khizana/widgets/victorian_scroll_modal.dart';

/// Full-screen luxury reception lobby with dark-emerald glassmorphic login card.
class ReceptionLoginScreen extends StatefulWidget {
  const ReceptionLoginScreen({super.key, AuthService? authService})
      : _authService = authService;

  final AuthService? _authService;

  @override
  State<ReceptionLoginScreen> createState() => _ReceptionLoginScreenState();
}

class _ReceptionLoginScreenState extends State<ReceptionLoginScreen> {
  late final AuthService _authService;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _authService = widget._authService ?? AuthService();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await _authService.signInWithEmailAndPassword(
        email: _emailController.text,
        password: _passwordController.text,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = AuthService.mapAuthErrorToFrench(e);
      });
    }
  }

  InputDecoration _velvetFieldDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    final hairline = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: AppColors.gold.withValues(alpha: 0.45),
        width: 0.9,
      ),
    );
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: AppColors.ivory.withValues(alpha: 0.8),
        fontSize: 13.5,
      ),
      prefixIcon: Icon(icon, color: AppColors.gold, size: 20),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: Colors.black.withValues(alpha: 0.2),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: hairline,
      enabledBorder: hairline,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.gold, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFFFB4AB)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFFFB4AB), width: 1.4),
      ),
      errorStyle: const TextStyle(color: Color(0xFFFFB4AB)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 100% full-screen palace reception lobby (top to bottom)
          Image.asset(
            'assets/images/reception_bg.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          // Soft ambient vignette preserving warm golden chandeliers
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.12),
                  Colors.black.withValues(alpha: 0.62),
                ],
                stops: const [0.0, 0.42, 1.0],
              ),
            ),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 20,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 40,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Top Brand Logo with subtle warm radial glow
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Column(
                            children: [
                              Container(
                                width: 112,
                                height: 112,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      AppColors.gold.withValues(alpha: 0.38),
                                      const Color(0xFFFFEAB0)
                                          .withValues(alpha: 0.14),
                                      Colors.transparent,
                                    ],
                                    stops: const [0.0, 0.45, 1.0],
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Image.asset(
                                  'assets/images/logo.png',
                                  height: 78,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'KHIZANA',
                                style: GoogleFonts.playfairDisplay(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ivory,
                                  letterSpacing: 6.5,
                                  shadows: [
                                    Shadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.75),
                                      blurRadius: 16,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'RÉCEPTION PRIVÉE',
                                style: GoogleFonts.poppins(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.gold,
                                  letterSpacing: 3.4,
                                  shadows: [
                                    Shadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.8),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Lower-center glassmorphic card & refined gold links
                        Column(
                          children: [
                            const SizedBox(height: 24),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 420),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.48),
                                      blurRadius: 28,
                                      offset: const Offset(0, 14),
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                      sigmaX: 14,
                                      sigmaY: 14,
                                    ),
                                    child: Container(
                                      padding: const EdgeInsets.fromLTRB(
                                        22,
                                        24,
                                        22,
                                        22,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xCC0F291E),
                                        borderRadius: BorderRadius.circular(24),
                                        border: Border.all(
                                          color: AppColors.gold,
                                          width: 1,
                                        ),
                                      ),
                                      child: Form(
                                        key: _formKey,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              'Bienvenue',
                                              textAlign: TextAlign.center,
                                              style:
                                                  GoogleFonts.playfairDisplay(
                                                color: AppColors.ivory,
                                                fontSize: 24,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              'Maison de Haute Location',
                                              textAlign: TextAlign.center,
                                              style: GoogleFonts.poppins(
                                                color: AppColors.gold
                                                    .withValues(alpha: 0.92),
                                                fontSize: 12,
                                                letterSpacing: 1.2,
                                              ),
                                            ),
                                            const SizedBox(height: 20),
                                            TextFormField(
                                              controller: _emailController,
                                              keyboardType:
                                                  TextInputType.emailAddress,
                                              textInputAction:
                                                  TextInputAction.next,
                                              style: const TextStyle(
                                                color: AppColors.ivory,
                                              ),
                                              decoration:
                                                  _velvetFieldDecoration(
                                                label: 'Adresse e-mail',
                                                icon: Icons.email_outlined,
                                              ),
                                              validator: (value) {
                                                if (value == null ||
                                                    !value.contains('@')) {
                                                  return 'Veuillez saisir un e-mail valide.';
                                                }
                                                return null;
                                              },
                                            ),
                                            const SizedBox(height: 14),
                                            TextFormField(
                                              controller: _passwordController,
                                              obscureText: _obscurePassword,
                                              textInputAction:
                                                  TextInputAction.done,
                                              onFieldSubmitted: (_) =>
                                                  _signIn(),
                                              style: const TextStyle(
                                                color: AppColors.ivory,
                                              ),
                                              decoration:
                                                  _velvetFieldDecoration(
                                                label: 'Mot de passe',
                                                icon: Icons.lock_outline,
                                                suffixIcon: IconButton(
                                                  icon: Icon(
                                                    _obscurePassword
                                                        ? Icons
                                                            .visibility_outlined
                                                        : Icons
                                                            .visibility_off_outlined,
                                                    color: AppColors.ivory
                                                        .withValues(
                                                      alpha: 0.75,
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    setState(() {
                                                      _obscurePassword =
                                                          !_obscurePassword;
                                                    });
                                                  },
                                                ),
                                              ),
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return 'Veuillez saisir votre mot de passe.';
                                                }
                                                return null;
                                              },
                                            ),
                                            if (_errorMessage != null) ...[
                                              const SizedBox(height: 14),
                                              Container(
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: AppColors.plum
                                                      .withValues(alpha: 0.7),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                    color: const Color(
                                                      0xFFFFB4AB,
                                                    ).withValues(alpha: 0.55),
                                                  ),
                                                ),
                                                child: Text(
                                                  _errorMessage!,
                                                  textAlign: TextAlign.center,
                                                  style: const TextStyle(
                                                    color: Color(0xFFFFDAD6),
                                                    fontSize: 12.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                            const SizedBox(height: 20),
                                            // Metallic gold-gradient CTA button
                                            DecoratedBox(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                gradient: const LinearGradient(
                                                  colors: [
                                                    Color(0xFFF3DE9C),
                                                    Color(0xFFD4AF37),
                                                    Color(0xFFA88228),
                                                  ],
                                                ),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: AppColors.gold
                                                        .withValues(
                                                      alpha: 0.34,
                                                    ),
                                                    blurRadius: 14,
                                                    offset: const Offset(0, 5),
                                                  ),
                                                ],
                                              ),
                                              child: ElevatedButton(
                                                onPressed:
                                                    _isLoading ? null : _signIn,
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  shadowColor:
                                                      Colors.transparent,
                                                  foregroundColor:
                                                      AppColors.emeraldDark,
                                                  padding: const EdgeInsets
                                                      .symmetric(vertical: 15),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                      12,
                                                    ),
                                                  ),
                                                ),
                                                child: _isLoading
                                                    ? const SizedBox(
                                                        height: 20,
                                                        width: 20,
                                                        child:
                                                            CircularProgressIndicator(
                                                          strokeWidth: 2.2,
                                                          color: AppColors
                                                              .emeraldDark,
                                                        ),
                                                      )
                                                    : const Text(
                                                        'Entrer dans la boutique',
                                                        style: TextStyle(
                                                          fontSize: 15,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            // Two refined gold links below the card
                            Wrap(
                              alignment: WrapAlignment.center,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              spacing: 8,
                              runSpacing: 4,
                              children: [
                                TextButton(
                                  onPressed: _isLoading
                                      ? null
                                      : () => showVictorianScrollModal(
                                            context,
                                            mode: ScrollModalMode.register,
                                            authService: _authService,
                                          ),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.gold,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                  ),
                                  child: Text(
                                    'Créer un compte',
                                    style: GoogleFonts.poppins(
                                      color: AppColors.gold,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.gold
                                          .withValues(alpha: 0.75),
                                      shadows: [
                                        Shadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.8),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Text(
                                  '•',
                                  style: TextStyle(
                                    color:
                                        AppColors.gold.withValues(alpha: 0.7),
                                    fontSize: 14,
                                  ),
                                ),
                                TextButton(
                                  onPressed: _isLoading
                                      ? null
                                      : () => showVictorianScrollModal(
                                            context,
                                            mode: ScrollModalMode.resetPassword,
                                            authService: _authService,
                                          ),
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.gold,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                  ),
                                  child: Text(
                                    'Mot de passe oublié',
                                    style: GoogleFonts.poppins(
                                      color: AppColors.gold,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w500,
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.gold
                                          .withValues(alpha: 0.75),
                                      shadows: [
                                        Shadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.8),
                                          blurRadius: 8,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
