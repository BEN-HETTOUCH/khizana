import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khizana/services/auth_service.dart';
import 'package:khizana/theme/app_theme.dart';

enum ScrollModalMode { register, resetPassword }

const Color _headerBurgundy = Color(0xFF3B1219);
const Color _inkText = Color(0xFF23110A);
const Color _sepiaMuted = Color(0xFF6B4F3B);
const Color _antiqueBronze = Color(0xFFB8860B);
const Color _fieldTint = Color(0x33D4AF37);

/// Displays the seamless unrolling Victorian parchment scroll over a blurred backdrop.
Future<void> showVictorianScrollModal(
  BuildContext context, {
  required ScrollModalMode mode,
  AuthService? authService,
}) {
  return showGeneralDialog<void>(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Fermer le parchemin',
    barrierColor: Colors.black.withValues(alpha: 0.68),
    transitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (dialogContext, _, __) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: VictorianScrollModal(
          mode: mode,
          authService: authService ?? AuthService(),
        ),
      );
    },
  );
}

/// Animated Victorian scroll dialog using `assets/scroll/victorian_scroll.png`.
class VictorianScrollModal extends StatefulWidget {
  const VictorianScrollModal({
    super.key,
    required this.mode,
    required this.authService,
  });

  final ScrollModalMode mode;
  final AuthService authService;

  @override
  State<VictorianScrollModal> createState() => _VictorianScrollModalState();
}

class _VictorianScrollModalState extends State<VictorianScrollModal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _unrollAnimation;
  late final Animation<double> _depthScale;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _isClosing = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
      reverseDuration: const Duration(milliseconds: 440),
    );
    _unrollAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _depthScale = Tween<double>(begin: 0.93, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _closeWithAnimation() async {
    if (_isClosing) return;
    _isClosing = true;
    await _controller.reverse();
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      if (widget.mode == ScrollModalMode.register) {
        await widget.authService.registerClient(
          name: _nameController.text,
          phone: _phoneController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
        if (!mounted) return;
        await _closeWithAnimation();
      } else {
        await widget.authService.sendPasswordResetEmail(_emailController.text);
        if (!mounted) return;
        setState(() {
          _isLoading = false;
          _successMessage =
              'Un lien de réinitialisation a été envoyé à ${_emailController.text.trim()}.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = AuthService.mapAuthErrorToFrench(e);
      });
    }
  }

  /// Antique recessed parchment input fields with subtle bronze borders.
  InputDecoration _antiqueFieldDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(
        color: _antiqueBronze,
        width: 1.0,
      ),
    );
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.poppins(
        color: _sepiaMuted,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      floatingLabelStyle: GoogleFonts.poppins(
        color: _headerBurgundy,
        fontSize: 11.5,
        fontWeight: FontWeight.w600,
      ),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 10, right: 6),
        child: Icon(icon, size: 16, color: _headerBurgundy.withValues(alpha: 0.78)),
      ),
      prefixIconConstraints: const BoxConstraints(minWidth: 32, minHeight: 32),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: _fieldTint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: _headerBurgundy, width: 1.35),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.error, width: 1.0),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.error, width: 1.3),
      ),
      errorStyle: const TextStyle(fontSize: 10.2, height: 1.1),
    );
  }

  /// Crops the transparent side margins of `victorian_scroll.png` so the wooden
  /// rollers & parchment span cleanly across the full 94% container width, and
  /// adds subtle depth shadows under the top and bottom rollers.
  Widget _buildSeamlessScrollBackdrop({
    required double scrollWidth,
    required double scrollHeight,
  }) {
    final croppedImageWidth = scrollWidth * 1.31;
    final croppedImageHeight = scrollHeight * 1.09;

    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (bounds) {
              return const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.transparent,
                  Colors.white,
                  Colors.white,
                  Colors.transparent,
                ],
                stops: [0.0, 0.02, 0.98, 1.0],
              ).createShader(bounds);
            },
            child: OverflowBox(
              alignment: Alignment.center,
              minWidth: croppedImageWidth,
              maxWidth: croppedImageWidth,
              minHeight: croppedImageHeight,
              maxHeight: croppedImageHeight,
              child: Image.asset(
                'assets/scroll/victorian_scroll.png',
                width: croppedImageWidth,
                height: croppedImageHeight,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ),
        // Subtle drop shadow cast beneath the top wooden roller
        Positioned(
          top: scrollHeight * 0.095,
          left: scrollWidth * 0.11,
          right: scrollWidth * 0.11,
          height: 18,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.22),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        // Subtle ambient shadow resting above the bottom wooden roller
        Positioned(
          bottom: scrollHeight * 0.105,
          left: scrollWidth * 0.11,
          right: scrollWidth * 0.11,
          height: 18,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.20),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOrnamentalDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '✦',
            style: TextStyle(color: _antiqueBronze, fontSize: 10),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              height: 0.9,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    _antiqueBronze,
                    AppColors.gold,
                    _antiqueBronze,
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          const Text(
            '✦',
            style: TextStyle(color: _antiqueBronze, fontSize: 10),
          ),
        ],
      ),
    );
  }

  Widget _buildRoyalSubmitButton({required bool isRegister}) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF7E264D),
            AppColors.plum,
            AppColors.plumDark,
          ],
        ),
        border: Border.all(
          color: AppColors.gold,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF23110A).withValues(alpha: 0.34),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: AppColors.gold.withValues(alpha: 0.28),
            blurRadius: 6,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          foregroundColor: AppColors.ivory,
          disabledBackgroundColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: _isLoading
            ? const SizedBox(
                height: 18,
                width: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.gold,
                ),
              )
            : Text(
                isRegister ? 'Sceller l\'inscription' : 'Envoyer le lien',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.6,
                  color: const Color(0xFFFFF4D2),
                ),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRegister = widget.mode == ScrollModalMode.register;
    final screenSize = MediaQuery.sizeOf(context);

    // Broad, generous parchment scroll: 94% screen width, max 480px
    final scrollWidth = (screenSize.width * 0.94).clamp(0.0, 480.0);
    final desiredHeight = isRegister ? scrollWidth * 1.44 : scrollWidth * 1.18;
    final scrollHeight = desiredHeight.clamp(
      isRegister ? 520.0 : 410.0,
      screenSize.height * 0.86,
    );

    // Generous safe inner padding keeping every element well inside the gold
    // filigree borders and cleanly above the bottom red wax seal.
    final horizontalPadding = (scrollWidth * 0.145).clamp(48.0, 62.0);
    final topPadding = (scrollHeight * 0.135).clamp(68.0, 82.0);
    final bottomPadding = (scrollHeight * 0.17).clamp(84.0, 108.0);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _closeWithAnimation();
        }
      },
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.scale(
                scale: _depthScale.value,
                child: ClipRect(
                  child: Align(
                    alignment: Alignment.center,
                    heightFactor: _unrollAnimation.value.clamp(0.02, 1.0),
                    child: Opacity(
                      opacity: _unrollAnimation.value.clamp(0.0, 1.0),
                      child: child,
                    ),
                  ),
                ),
              );
            },
            child: SizedBox(
              width: scrollWidth,
              height: scrollHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildSeamlessScrollBackdrop(
                    scrollWidth: scrollWidth,
                    scrollHeight: scrollHeight,
                  ),
                  // Close button styled as a subtle antique ink circle inside
                  // the top-right inner corner of the parchment frame.
                  Positioned(
                    top: topPadding - 6,
                    right: horizontalPadding - 2,
                    child: InkWell(
                      onTap: _isLoading ? null : _closeWithAnimation,
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _headerBurgundy.withValues(alpha: 0.08),
                          border: Border.all(
                            color: _antiqueBronze.withValues(alpha: 0.65),
                            width: 0.9,
                          ),
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 15,
                          color: _headerBurgundy,
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      topPadding,
                      horizontalPadding,
                      bottomPadding,
                    ),
                    child: Center(
                      child: SingleChildScrollView(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 26,
                                ),
                                child: Text(
                                  isRegister
                                      ? 'Registre Privé'
                                      : 'Clé Oubliée',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.playfairDisplay(
                                    color: _headerBurgundy,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 22,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                              _buildOrnamentalDivider(),
                              Text(
                                isRegister
                                    ? 'Rejoignez la Maison Khizana'
                                    : 'Recevez votre lien par e-mail',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  color: _sepiaMuted,
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              const SizedBox(height: 14),
                              if (isRegister) ...[
                                TextFormField(
                                  controller: _nameController,
                                  textCapitalization: TextCapitalization.words,
                                  style: const TextStyle(
                                    color: _inkText,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: _antiqueFieldDecoration(
                                    label: 'Nom complet',
                                    icon: Icons.person_outline,
                                  ),
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().length < 2) {
                                      return 'Nom requis.';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: const TextStyle(
                                    color: _inkText,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: _antiqueFieldDecoration(
                                    label: 'Téléphone (+212...)',
                                    icon: Icons.phone_outlined,
                                  ),
                                  validator: (value) {
                                    if (value == null ||
                                        value.trim().length < 8) {
                                      return 'Numéro valide requis.';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 10),
                              ],
                              TextFormField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: const TextStyle(
                                  color: _inkText,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                                decoration: _antiqueFieldDecoration(
                                  label: 'Adresse e-mail',
                                  icon: Icons.email_outlined,
                                ),
                                validator: (value) {
                                  if (value == null || !value.contains('@')) {
                                    return 'E-mail valide requis.';
                                  }
                                  return null;
                                },
                              ),
                              if (isRegister) ...[
                                const SizedBox(height: 10),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  style: const TextStyle(
                                    color: _inkText,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  decoration: _antiqueFieldDecoration(
                                    label: 'Mot de passe',
                                    icon: Icons.lock_outline,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        size: 16,
                                        color: _sepiaMuted,
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.length < 6) {
                                      return 'Min. 6 caractères.';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                              if (_errorMessage != null) ...[
                                const SizedBox(height: 10),
                                Text(
                                  _errorMessage!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: AppColors.error,
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              if (_successMessage != null) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: AppColors.emerald
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: AppColors.emerald
                                          .withValues(alpha: 0.45),
                                    ),
                                  ),
                                  child: Text(
                                    _successMessage!,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: AppColors.emeraldDark,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 16),
                              if (_successMessage != null)
                                ElevatedButton(
                                  onPressed: _closeWithAnimation,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.emerald,
                                    foregroundColor: AppColors.gold,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 11,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                      side: const BorderSide(
                                        color: AppColors.gold,
                                        width: 1,
                                      ),
                                    ),
                                  ),
                                  child: Text(
                                    'Fermer',
                                    style: GoogleFonts.playfairDisplay(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                )
                              else
                                _buildRoyalSubmitButton(
                                  isRegister: isRegister,
                                ),
                            ],
                          ),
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
    );
  }
}
