import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:khizana/screens/auth/reception_login_screen.dart';
import 'package:khizana/theme/app_theme.dart';

/// Cinematic 3D swinging boutique doors revealing the glowing reception lobby.
class BoutiqueDoorsSplash extends StatefulWidget {
  const BoutiqueDoorsSplash({super.key});

  @override
  State<BoutiqueDoorsSplash> createState() => _BoutiqueDoorsSplashState();
}

class _BoutiqueDoorsSplashState extends State<BoutiqueDoorsSplash>
    with TickerProviderStateMixin {
  late final AnimationController _openController;
  late final AnimationController _pulseController;

  late final Animation<double> _pulseScale;
  late final Animation<double> _pulseGlow;

  late final Animation<double> _promptFade;
  late final Animation<double> _keyTurn;
  late final Animation<double> _keyFadeOut;
  late final Animation<double> _doorSwing;
  late final Animation<double> _lobbyScale;

  bool _doorsFinished = false;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulseScale = Tween<double>(begin: 0.95, end: 1.07).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
    _pulseGlow = Tween<double>(begin: 0.28, end: 0.72).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _openController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _promptFade = CurvedAnimation(
      parent: _openController,
      curve: const Interval(0.0, 0.22, curve: Curves.easeOut),
    );
    _keyTurn = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: -0.06)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -0.06, end: 0.25)
            .chain(CurveTween(curve: Curves.easeInOutCubic)),
        weight: 70,
      ),
    ]).animate(
      CurvedAnimation(
        parent: _openController,
        curve: const Interval(0.05, 0.36),
      ),
    );
    _keyFadeOut = CurvedAnimation(
      parent: _openController,
      curve: const Interval(0.32, 0.46, curve: Curves.easeOut),
    );
    _doorSwing = CurvedAnimation(
      parent: _openController,
      curve: const Interval(0.36, 1.0, curve: Curves.easeInOutCubic),
    );
    _lobbyScale = Tween<double>(begin: 0.94, end: 1.0).animate(
      CurvedAnimation(
        parent: _openController,
        curve: const Interval(0.36, 1.0, curve: Curves.easeOutCubic),
      ),
    );

    _openController.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _doorsFinished = true);
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _openController.dispose();
    super.dispose();
  }

  void _openDoors() {
    if (!_openController.isAnimating && !_openController.isCompleted) {
      _pulseController.stop();
      _openController.forward();
    }
  }

  Widget _buildDoorHalf({
    required double screenWidth,
    required double screenHeight,
    required Alignment alignment,
  }) {
    return ClipRect(
      child: OverflowBox(
        minWidth: screenWidth,
        maxWidth: screenWidth,
        minHeight: screenHeight,
        maxHeight: screenHeight,
        alignment: alignment,
        child: Image.asset(
          'assets/doors/boutique_doors.jpg',
          width: screenWidth,
          height: screenHeight,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildDepthShadow({
    required double swing,
    required bool isLeft,
  }) {
    final shadowAlpha = (swing * 0.55).clamp(0.0, 0.55);
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: isLeft ? Alignment.centerLeft : Alignment.centerRight,
          end: isLeft ? Alignment.centerRight : Alignment.centerLeft,
          colors: [
            Colors.black.withValues(alpha: shadowAlpha * 0.9),
            Colors.black.withValues(alpha: shadowAlpha * 0.32),
            Colors.black.withValues(alpha: shadowAlpha * 0.65),
          ],
          stops: const [0.0, 0.55, 1.0],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    final halfWidth = screenWidth / 2;

    return Scaffold(
      backgroundColor: AppColors.emeraldDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Glowing boutique interior directly underneath the doors
          AnimatedBuilder(
            animation: _lobbyScale,
            builder: (context, child) {
              return Transform.scale(
                scale: _doorsFinished ? 1.0 : _lobbyScale.value,
                child: child,
              );
            },
            child: const ReceptionLoginScreen(),
          ),
          if (!_doorsFinished)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _openDoors,
              child: AnimatedBuilder(
                animation: Listenable.merge([_openController, _pulseController]),
                builder: (context, _) {
                  final swing = _doorSwing.value;
                  final promptOpacity =
                      (1.0 - _promptFade.value).clamp(0.0, 1.0);
                  final keyOpacity =
                      (1.0 - _keyFadeOut.value).clamp(0.0, 1.0);
                  // Sub-pixel overlap closes any seam while doors are shut.
                  final seamOverlap = swing < 0.01 ? 0.8 : 0.0;
                  // Subtle golden crack of light as the doors begin parting.
                  final lightSeamOpacity =
                      (swing > 0.0 && swing < 0.35)
                          ? math.sin((swing / 0.35) * math.pi) * 0.55
                          : 0.0;

                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      // Left door panel swinging inward with 3D perspective
                      Positioned(
                        top: 0,
                        bottom: 0,
                        left: 0,
                        width: halfWidth + seamOverlap,
                        child: Transform(
                          alignment: Alignment.centerLeft,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.0015)
                            ..rotateY(swing * math.pi * 0.56),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              _buildDoorHalf(
                                screenWidth: screenWidth,
                                screenHeight: screenHeight,
                                alignment: Alignment.centerLeft,
                              ),
                              if (swing > 0.005)
                                _buildDepthShadow(swing: swing, isLeft: true),
                            ],
                          ),
                        ),
                      ),
                      // Right door panel swinging inward with 3D perspective
                      Positioned(
                        top: 0,
                        bottom: 0,
                        right: 0,
                        width: halfWidth,
                        child: Transform(
                          alignment: Alignment.centerRight,
                          transform: Matrix4.identity()
                            ..setEntry(3, 2, 0.0015)
                            ..rotateY(-swing * math.pi * 0.56),
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              _buildDoorHalf(
                                screenWidth: screenWidth,
                                screenHeight: screenHeight,
                                alignment: Alignment.centerRight,
                              ),
                              if (swing > 0.005)
                                _buildDepthShadow(swing: swing, isLeft: false),
                            ],
                          ),
                        ),
                      ),
                      // Warm golden light spilling through as doors unlatch
                      if (lightSeamOpacity > 0.01)
                        IgnorePointer(
                          child: Center(
                            child: Opacity(
                              opacity: lightSeamOpacity,
                              child: Container(
                                width: 64 + (swing * 180),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.gold.withValues(alpha: 0.0),
                                      const Color(0xFFFFF2C2)
                                          .withValues(alpha: 0.65),
                                      AppColors.gold.withValues(alpha: 0.0),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      // Gentle ambient vignette before opening
                      if (promptOpacity > 0.01)
                        IgnorePointer(
                          child: Opacity(
                            opacity: promptOpacity,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.32),
                                    Colors.black.withValues(alpha: 0.08),
                                    Colors.black.withValues(alpha: 0.52),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      // Pulsing golden key emblem positioned at the center keyhole
                      if (keyOpacity > 0.01)
                        IgnorePointer(
                          child: Align(
                            alignment: const Alignment(0, 0.06),
                            child: Opacity(
                              opacity: keyOpacity,
                              child: Transform.scale(
                                scale: _openController.isAnimating
                                    ? 1.0
                                    : _pulseScale.value,
                                child: RotationTransition(
                                  turns: _keyTurn,
                                  child: Container(
                                    width: 124,
                                    height: 124,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: RadialGradient(
                                        colors: [
                                          AppColors.gold.withValues(
                                            alpha: _openController.isAnimating
                                                ? 0.58
                                                : _pulseGlow.value * 0.52,
                                          ),
                                          AppColors.gold.withValues(alpha: 0.0),
                                        ],
                                      ),
                                    ),
                                    alignment: Alignment.center,
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      height: 84,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      // Refined serif prompt near the bottom
                      if (promptOpacity > 0.01)
                        IgnorePointer(
                          child: Opacity(
                            opacity: promptOpacity,
                            child: SafeArea(
                              child: Align(
                                alignment: const Alignment(0, 0.84),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 28,
                                  ),
                                  child: Text(
                                    'Touchez les portes pour entrer',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.playfairDisplay(
                                      color: AppColors.ivory,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: 1.3,
                                      shadows: [
                                        Shadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.88),
                                          blurRadius: 16,
                                        ),
                                        Shadow(
                                          color: AppColors.gold
                                              .withValues(alpha: 0.45),
                                          blurRadius: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
