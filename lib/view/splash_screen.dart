import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/spacing.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // 1. Dynamic Background Glow Orbs for 3D depth perception
          Positioned(
            top: -100,
            right: -50,
            child: _GlowOrb(color: AppColors.accent, size: 450),
          ).animate(onPlay: (c) => c.repeat(reverse: true))
              .moveY(begin: -30, end: 30, duration: 4.seconds),

          Positioned(
            bottom: -100,
            left: -50,
            child: _GlowOrb(color: AppColors.secondary, size: 400),
          ).animate(onPlay: (c) => c.repeat(reverse: true))
              .moveX(begin: -40, end: 40, duration: 5.seconds),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 2. PREMIUM 3D SQUARE LOGO BOX
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(40),
                    gradient: LinearGradient(
                      colors: [
                        AppColors.accent.withOpacity(0.1),
                        Colors.white.withOpacity(0.05)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      // Deep Outer Shadow
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 40,
                        offset: const Offset(10, 20),
                      ),
                      // Soft Glow Shadow
                      BoxShadow(
                        color: AppColors.accent.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: -5,
                      )
                    ],
                    border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1.5
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Inner Glowing Brand Box
                      Container(
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: AppColors.accentGradient,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              offset: Offset(4, 8),
                              blurRadius: 12,
                            )
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Image.asset(
                            'assets/images/applogo.png',
                            fit: BoxFit.contain,
                            // Fallback if image is missing
                            errorBuilder: (context, error, stackTrace) => const Center(
                              child: Text(
                                  'BP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 48,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -2,
                                  )
                              ),
                            ),
                          ),
                        ),
                      ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
                    ],
                  ),
                ),

                const SizedBox(height: AppSpacing.xl3),

                // 3. TYPOGRAPHY & BRANDING
                Text(
                  'Be Practical',
                  style: AppTextStyles.display.copyWith(
                      color: Colors.white,
                      fontSize: 44,
                      letterSpacing: -2,
                      fontWeight: FontWeight.w900,
                      shadows: [
                        Shadow(
                            color: AppColors.accent.withOpacity(0.5),
                            blurRadius: 20
                        )
                      ]
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),

                Text(
                  'MASTER REAL-WORLD SKILLS',
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: Colors.white.withOpacity(0.3),
                    letterSpacing: 6,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                  ),
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),

                const SizedBox(height: 80),

                // 4. FUTURISTIC LOADER
                SizedBox(
                  width: 50,
                  height: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      backgroundColor: Colors.white10,
                      valueColor: AlwaysStoppedAnimation(AppColors.accent),
                    ),
                  ),
                ).animate().fadeIn(delay: 1.seconds),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowOrb({required this.color, required this.size});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(0.15),
            color.withOpacity(0)
          ],
        ),
      ),
    );
  }
}