import 'dart:io'; // Required for File
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:image_picker/image_picker.dart'; // Add this
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/spacing.dart';
import '../viewmodel/auth_provider.dart';
import '../components/buttons/secondary_button.dart';
import '../components/common/loading_widget.dart';
import '../components/cards/primary_card.dart';
import '../components/buttons/primary_button.dart';
import '../components/common/skill_badge.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> with SingleTickerProviderStateMixin {
  late TextEditingController _bioController;
  bool _isEditingBio = false;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController();
  }

  @override
  void dispose() {
    _bioController.dispose();
    super.dispose();
  }

  // REAL FEATURE: Pick Image from Camera or Gallery
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 75,
      );

      if (pickedFile != null) {
        // Update the provider and save path locally
        ref.read(authProvider.notifier).updateAvatar(pickedFile.path);

        if (mounted) {
          Navigator.pop(context); // Close the picker sheet
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile picture updated! 📸')),
          );
        }
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  void _showAvatarPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Change Photo', style: AppTextStyles.heading.copyWith(fontWeight: FontWeight.w900)),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _PickerOption(
                  icon: Icons.camera_alt_rounded,
                  label: 'Camera',
                  onTap: () => _pickImage(ImageSource.camera),
                ),
                _PickerOption(
                  icon: Icons.photo_library_rounded,
                  label: 'Gallery',
                  onTap: () => _pickImage(ImageSource.gallery),
                ),
              ],
            ),
            const SizedBox(height: 24),
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ],
        ),
      ),
    );
  }

  void _showEditNameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Text('Update Name', style: AppTextStyles.heading.copyWith(fontWeight: FontWeight.w900)),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: "Full Name",
            filled: true,
            fillColor: AppColors.surface,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                ref.read(authProvider.notifier).updateName(controller.text.trim());
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final user = authState.user;

    if (user == null) return const Scaffold(body: LoadingWidget());
    _bioController.text = user.bio;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            stretch: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: AppColors.primaryGradient,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 20),
                        // Avatar Display Logic
                        GestureDetector(
                          onTap: () => _showAvatarPicker(context),
                          child: Stack(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: AppColors.accent.withOpacity(0.5), width: 2),
                                ),
                                child: CircleAvatar(
                                  radius: 60,
                                  backgroundColor: Colors.white10,
                                  // This checks if the avatar is a file path or a default emoji
                                  backgroundImage: user.avatar.contains('/')
                                      ? FileImage(File(user.avatar))
                                      : null,
                                  child: user.avatar.contains('/')
                                      ? null
                                      : Text(user.avatar, style: const TextStyle(fontSize: 50)),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                                  child: const Icon(Icons.camera_alt_rounded, size: 20, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),

                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(width: 44),
                            Text(user.name, style: AppTextStyles.display.copyWith(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
                            IconButton(
                              icon: const Icon(Icons.edit_square, color: AppColors.accent, size: 24),
                              onPressed: () => _showEditNameDialog(context, user.name),
                            ),
                          ],
                        ),
                        Text(user.role.toUpperCase(), style: AppTextStyles.caption.copyWith(color: AppColors.accent, fontWeight: FontWeight.w900, letterSpacing: 2)),

                        const SizedBox(height: 32),
                        _XPProgressBar(current: user.xp, next: user.nextLevelXp, level: user.level),

                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _HeaderStat(label: 'STREAK', value: '${user.stats.learningStreak}d'),
                            _StatDivider(),
                            _HeaderStat(label: 'APPLIED', value: '${user.stats.applicationsSubmitted}'),
                            _StatDivider(),
                            _HeaderStat(label: 'OFFERS', value: '${user.stats.offersReceived}'),
                          ],
                        ).animate().fadeIn(delay: 400.ms),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _SectionHeader(title: 'Bio'),
                  const SizedBox(height: 8),
                  PrimaryCard(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        if (_isEditingBio)
                          TextField(controller: _bioController, maxLines: 3, maxLength: 150, decoration: const InputDecoration(border: InputBorder.none))
                        else
                          Text(user.bio, style: AppTextStyles.bodyLarge.copyWith(height: 1.5)),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () {
                              if (_isEditingBio) ref.read(authProvider.notifier).updateBio(_bioController.text);
                              setState(() => _isEditingBio = !_isEditingBio);
                            },
                            icon: Icon(_isEditingBio ? Icons.check_circle : Icons.edit, color: AppColors.accent),
                            label: Text(_isEditingBio ? 'Save' : 'Edit'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  _SectionHeader(title: 'Settings'),
                  const SizedBox(height: 12),
                  _SettingsGroup(children: [
                    _SettingTile(icon: Icons.notifications_none, title: 'Notifications', color: Colors.blue, onTap: () => context.push('/notifications')),
                    _SettingTile(icon: Icons.lock_outline, title: 'Privacy', color: Colors.green, onTap: () => context.push('/privacy')),
                  ]),
                  const SizedBox(height: 40),
                  SecondaryButton(label: 'Sign Out', icon: Icons.logout_rounded, onPressed: () => ref.read(authProvider.notifier).logout()),
                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PickerOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _PickerOption({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: AppColors.accent, size: 32),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _XPProgressBar extends StatelessWidget {
  final int current, next, level;
  const _XPProgressBar({required this.current, required this.next, required this.level});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('LEVEL $level', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1)),
            Text('$current / $next XP', style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: current / next,
            minHeight: 10,
            backgroundColor: Colors.white10,
            valueColor: const AlwaysStoppedAnimation(AppColors.accent),
          ),
        ),
      ],
    ),
  );
}

class _HeaderStat extends StatelessWidget {
  final String label, value;
  const _HeaderStat({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(value, style: AppTextStyles.bodyLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w900)),
    Text(label, style: AppTextStyles.caption.copyWith(color: Colors.white54, fontWeight: FontWeight.bold)),
  ]);
}

class _StatDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(height: 20, width: 1, margin: const EdgeInsets.symmetric(horizontal: 20), color: Colors.white10);
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});
  @override
  Widget build(BuildContext context) => Text(title, style: AppTextStyles.heading.copyWith(fontSize: 18, fontWeight: FontWeight.w900));
}

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  const _SettingsGroup({required this.children});
  @override
  Widget build(BuildContext context) => Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)), child: Column(children: children));
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;
  const _SettingTile({required this.icon, required this.title, required this.color, required this.onTap});
  @override
  Widget build(BuildContext context) => ListTile(
    onTap: onTap,
    leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: color, size: 20)),
    title: Text(title, style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w700)),
    trailing: const Icon(Icons.chevron_right_rounded, color: AppColors.muted),
  );
}