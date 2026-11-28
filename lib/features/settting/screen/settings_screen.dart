import 'dart:async';

import 'package:fixmate_ai/core/service/url_launcher_service.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:fixmate_ai/core/widgets/app_text.dart';
import 'package:fixmate_ai/features/auth/controller/auth_controller.dart';
import 'package:fixmate_ai/features/settting/widget/settings_tile.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _openUrl(WidgetRef ref, String url) async {
    await ref.read(urlLauncherServiceProvider).launchExternal(url);
  }

  void _showMessage(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.card,
        title: AppText(
          title,
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        content: const AppText(
          'This feature will be available soon.',
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const AppText('OK', fontSize: 13, color: AppColors.agua),
          ),
        ],
      ),
    );
  }

  Future<void> _logOut(WidgetRef ref) async {
    await ref.read(authControllerProvider.notifier).logout();
  }

  void _confirmLogout(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const AppText(
          'Logout',
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        content: const AppText(
          'Are you sure you want to logout?',
          fontSize: 12,
          color: AppColors.textSecondary,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const AppText(
              'Cancel',
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              unawaited(_logOut(ref));
            },
            child: const AppText(
              'Logout',
              fontSize: 13,
              color: Colors.redAccent,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppText(
                'Settings',
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              Gap(18.h),
              SettingsTile(
                icon: Icons.star_outline_rounded,
                title: 'Rate App',
                onTap: () => _showMessage(context, 'Rate App'),
              ),
              SettingsTile(
                icon: Icons.share_outlined,
                title: 'Share App',
                onTap: () => _showMessage(context, 'Share App'),
              ),
              SettingsTile(
                icon: Icons.lock_outline_rounded,
                title: 'Privacy Policy',
                onTap: () => _openUrl(
                  ref,
                  'https://fixmate-legal.netlify.app/privacy-policy',
                ),
              ),
              SettingsTile(
                icon: Icons.description_outlined,
                title: 'Terms and Conditions',
                onTap: () =>
                    _openUrl(ref, 'https://fixmate-legal.netlify.app/terms'),
              ),
              SettingsTile(
                icon: Icons.handshake_outlined,
                title: 'Agreement',
                onTap: () => _openUrl(
                  ref,
                  'https://fixmate-legal.netlify.app/user-agreement',
                ),
              ),
              SettingsTile(
                icon: Icons.mail_outline_rounded,
                title: 'Contact',
                onTap: () =>
                    _openUrl(ref, 'https://fixmate-legal.netlify.app/contact'),
              ),
              SettingsTile(
                icon: Icons.chat_bubble_outline_rounded,
                title: 'Feedback',
                onTap: () => _showMessage(context, 'Feedback'),
              ),
              SettingsTile(
                icon: Icons.logout_rounded,
                title: 'Logout',
                iconColor: Colors.redAccent,
                onTap: () => _confirmLogout(context, ref),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
