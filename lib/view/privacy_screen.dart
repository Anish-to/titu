import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodel/auth_provider.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;
    if (user == null) return const Scaffold();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Privacy & Safety')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          _buildToggle(ref, 'Public Profile', 'Allow others to see your level', user.settings.publicProfile, 'publicProfile'),
          _buildToggle(ref, 'Show Email', 'Make email visible to companies', user.settings.showEmail, 'showEmail'),
          _buildToggle(ref, '2-Factor Auth', 'Secure your account', user.settings.twoFactorEnabled, '2fa'),
          const Divider(height: 40),
          ListTile(
              title: const Text('Data Policy'),
              trailing: const Icon(Icons.open_in_new_rounded, size: 18),
              onTap: () {}
          ),
          ListTile(
              title: const Text('Terms of Service'),
              trailing: const Icon(Icons.open_in_new_rounded, size: 18),
              onTap: () {}
          ),
        ],
      ),
    );
  }

  Widget _buildToggle(WidgetRef ref, String title, String sub, bool val, String key) {
    return SwitchListTile(
      title: Text(title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold)),
      subtitle: Text(sub, style: AppTextStyles.caption),
      value: val,
      activeColor: AppColors.accent,
      onChanged: (v) => ref.read(authProvider.notifier).toggleSetting(key, v),
    );
  }
}