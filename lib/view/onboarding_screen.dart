import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/spacing.dart';
import '../components/buttons/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  final Set<int> _selectedInterests = {};
  String _selectedSkillLevel = '';

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FE),
      body: Stack(
        children: [
          // Background Glows
          Positioned(
            top: -100,
            right: -50,
            child: _BlurredCircle(color: AppColors.accent.withOpacity(0.12), size: 300),
          ),
          Positioned(
            bottom: -50,
            left: -50,
            child: _BlurredCircle(color: AppColors.primary.withOpacity(0.08), size: 250),
          ),

          Column(
            children: [
              if (_currentPage > 0)
                SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () => _pageController.previousPage(
                            duration: 300.ms,
                            curve: Curves.easeInOut,
                          ),
                          icon: const Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.primary),
                        ),
                        // Progress Dots
                        Row(
                          children: List.generate(3, (index) {
                            final isActive = _currentPage == index;
                            return AnimatedContainer(
                              duration: 300.ms,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: isActive ? 24 : 8,
                              height: 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: isActive ? AppColors.primary : AppColors.primary.withOpacity(0.1),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(width: 40),
                      ],
                    ),
                  ),
                ),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  onPageChanged: (index) => setState(() => _currentPage = index),
                  children: [
                    _buildWelcomePage(),
                    _buildInterestPage(),
                    _buildSkillLevelPage(),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomePage() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, Color(0xFF030213)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Premium Brand Logo (Matching Splash Style)
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(35),
                  gradient: LinearGradient(
                    colors: [AppColors.accent, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(color: AppColors.accent.withOpacity(0.4), blurRadius: 25)
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Image.asset(
                    'assets/images/applogo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Text('BP', style: TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w900, letterSpacing: -2)),
                    ),
                  ),
                ),
              ).animate().scale(duration: 800.ms, curve: Curves.easeOutBack),

              const SizedBox(height: AppSpacing.xl3),
              Text(
                'Be Practical',
                style: AppTextStyles.display.copyWith(color: Colors.white, fontSize: 44, letterSpacing: -1.5, fontWeight: FontWeight.w900),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.2),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Personalized career paths designed\njust for you.',
                style: AppTextStyles.bodyLarge.copyWith(color: Colors.white.withOpacity(0.6), height: 1.5),
                textAlign: TextAlign.center,
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
              const Spacer(),
              PrimaryButton(
                label: 'Start Your Journey',
                onPressed: () => _pageController.nextPage(duration: 400.ms, curve: Curves.easeInOut),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInterestPage() {
    final interests = [
      ('Mobile Dev', '📱'), ('Web Dev', '🌐'), ('Data Science', '📊'),
      ('Cloud Eng', '☁️'), ('Design', '🎨'), ('AI & ML', '🤖'),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),
            Text('What interests you?', style: AppTextStyles.display.copyWith(color: AppColors.primary, fontSize: 32)),
            const SizedBox(height: AppSpacing.sm),
            Text('Select at least one area to continue.', style: AppTextStyles.body.copyWith(color: AppColors.muted)),
            const SizedBox(height: AppSpacing.xl),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: interests.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedInterests.contains(index);
                  return GestureDetector(
                    onTap: () => setState(() => isSelected ? _selectedInterests.remove(index) : _selectedInterests.add(index)),
                    child: AnimatedContainer(
                      duration: 250.ms,
                      curve: Curves.easeInOut,
                      decoration: BoxDecoration(
                        gradient: isSelected
                            ? const LinearGradient(colors: [AppColors.primary, AppColors.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight)
                            : null,
                        color: isSelected ? null : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: isSelected ? AppColors.accent : AppColors.border, width: 2),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(isSelected ? 0.15 : 0.03),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(interests[index].$2, style: const TextStyle(fontSize: 40)),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            interests[index].$1,
                            style: AppTextStyles.body.copyWith(
                              color: isSelected ? Colors.white : AppColors.primary,
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().scale(delay: (index * 50).ms, curve: Curves.easeOutBack);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: PrimaryButton(
                label: 'Continue',
                onPressed: _selectedInterests.isNotEmpty
                    ? () => _pageController.nextPage(duration: 400.ms, curve: Curves.easeInOut)
                    : () {},
              ),
            ).animate().fadeIn(delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillLevelPage() {
    final levels = [
      (label: 'Beginner', icon: '🌱', desc: 'Starting my tech journey'),
      (label: 'Intermediate', icon: '🚀', desc: 'Built some projects already'),
      (label: 'Advanced', icon: '👑', desc: 'Ready for professional roles'),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.lg),
            Text('Your Level', style: AppTextStyles.display.copyWith(color: AppColors.primary, fontSize: 32)),
            const SizedBox(height: AppSpacing.sm),
            Text('We\'ll match opportunities to your experience.', style: AppTextStyles.body.copyWith(color: AppColors.muted)),
            const SizedBox(height: AppSpacing.xl2),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemCount: levels.length,
                itemBuilder: (context, index) {
                  final level = levels[index];
                  final isSelected = _selectedSkillLevel == level.label;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedSkillLevel = level.label),
                      child: AnimatedContainer(
                        duration: 300.ms,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: isSelected ? AppColors.primary : Colors.transparent, width: 2.5),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(isSelected ? 0.08 : 0.03),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 54, height: 54,
                              decoration: BoxDecoration(color: isSelected ? AppColors.accent.withOpacity(0.05) : const Color(0xFFF3F4F6), shape: BoxShape.circle),
                              child: Center(child: Text(level.icon, style: const TextStyle(fontSize: 28))),
                            ),
                            const SizedBox(width: AppSpacing.lg),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(level.label, style: AppTextStyles.bodyLarge.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                                  Text(level.desc, style: AppTextStyles.caption.copyWith(color: AppColors.muted)),
                                ],
                              ),
                            ),
                            if (isSelected) const Icon(Icons.check_circle_rounded, color: AppColors.primary, size: 28),
                          ],
                        ),
                      ),
                    ),
                  ).animate().slideX(begin: 0.1, delay: (index * 100).ms).fadeIn();
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xl),
              child: PrimaryButton(
                label: 'Complete Setup',
                onPressed: _selectedSkillLevel.isNotEmpty ? () => context.go('/login') : () {},
              ),
            ).animate().fadeIn(delay: 400.ms),
          ],
        ),
      ),
    );
  }
}

class _BlurredCircle extends StatelessWidget {
  final Color color;
  final double size;
  const _BlurredCircle({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}