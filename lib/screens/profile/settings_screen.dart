import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_language.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Text('Settings'.tr, style: AppTextStyles.titleLarge),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<SettingsProvider>(
        builder: (context, settings, child) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _buildSectionHeader('Account'.tr),
              _buildListTile('Personal Information'.tr, Icons.person_outline),
              _buildListTile('Security'.tr, Icons.security_rounded),
              const SizedBox(height: 24),
              _buildSectionHeader('Preferences'.tr),
              _buildListTile('Notifications'.tr, Icons.notifications_none_rounded),
              _buildLanguageTile(context, settings),
              _buildListTile(
                'Dark Mode'.tr,
                Icons.dark_mode_outlined,
                trailing: Switch(
                  value: settings.isDarkMode,
                  activeThumbColor: AppColors.primary,
                  onChanged: (v) => settings.toggleDarkMode(v),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLanguageTile(BuildContext context, SettingsProvider settings) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Icon(Icons.language_rounded, color: AppColors.primary),
      ),
      title: Text('Language'.tr, style: AppTextStyles.titleSmall),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(settings.languageCode.toUpperCase(), style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary)),
          const SizedBox(width: 8),
          Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textHint),
        ],
      ),
      onTap: () {
        showModalBottomSheet(
          context: context,
          backgroundColor: AppColors.surface,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
          builder: (context) {
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 12),
                  Container(width: 40, height: 4, decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2))),
                  const SizedBox(height: 20),
                  Text('Language'.tr, style: AppTextStyles.titleLarge),
                  const SizedBox(height: 16),
                  ListTile(
                    title: Text('English', style: AppTextStyles.bodyLarge),
                    trailing: settings.languageCode == 'en' ? const Icon(Icons.check_circle_rounded, color: AppColors.primary) : null,
                    onTap: () {
                      settings.setLanguage('en');
                      Navigator.pop(context);
                    },
                  ),
                  ListTile(
                    title: Text('Bahasa Indonesia', style: AppTextStyles.bodyLarge),
                    trailing: settings.languageCode == 'id' ? const Icon(Icons.check_circle_rounded, color: AppColors.primary) : null,
                    onTap: () {
                      settings.setLanguage('id');
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: AppTextStyles.headlineSmall),
    );
  }

  Widget _buildListTile(String title, IconData icon, {Widget? trailing}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: AppTextStyles.titleSmall),
      trailing: trailing ?? Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textHint),
      onTap: trailing != null ? null : () {},
    );
  }
}
