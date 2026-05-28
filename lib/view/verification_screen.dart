import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../viewmodel/auth_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../components/buttons/primary_button.dart';

class VerificationScreen extends ConsumerWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0, leading: const BackButton(color: Colors.black)),
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.mark_email_read_outlined, size: 100, color: AppColors.accent),
            const SizedBox(height: 32),
            Text('Check your Gmail', style: AppTextStyles.display.copyWith(color: Colors.black, fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 16),
            const Text(
              'We have sent a verification link to your email address. Please click the link to verify your account, then come back and log in.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, height: 1.5, fontSize: 16),
            ),
            const SizedBox(height: 48),
            PrimaryButton(
              label: 'I HAVE VERIFIED',
              onPressed: () {
                ref.read(authProvider.notifier).logout();
                context.go('/login');
              },
            ),
            const SizedBox(height: 24),
            const Text('Note: You cannot login until you click the link in your email.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}