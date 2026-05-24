import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_constants.dart';
import '../../config/app_language.dart';
import '../../providers/auth_provider.dart';
import '../../providers/settings_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.watch<SettingsProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader(context)),
          SliverToBoxAdapter(child: _buildStats()),
          SliverToBoxAdapter(child: _buildMenu(context)),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, auth, _) {
        ImageProvider imageProvider;
        if (auth.profileImage.isNotEmpty) {
          imageProvider = FileImage(File(auth.profileImage));
        } else {
          imageProvider = const CachedNetworkImageProvider(
              'https://i.pravatar.cc/200?img=11');
        }

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.primaryDark],
            ),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: Colors.white24,
                    backgroundImage: imageProvider,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(
                          context, AppConstants.routeEditProfile),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit_rounded,
                            size: 16, color: AppColors.primary),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(auth.name.isEmpty ? 'Guest' : auth.name,
                  style: AppTextStyles.headlineMedium
                      .copyWith(color: Colors.white)),
              const SizedBox(height: 4),
              Text(auth.email.isEmpty ? 'guest@email.com' : auth.email,
                  style: AppTextStyles.bodyMedium
                      .copyWith(color: Colors.white70)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStats() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
              child: _StatItem(
                  value: '2,540', label: 'Reward Points'.tr)),
          _VerticalDivider(),
          Expanded(
              child: _StatItem(value: '28', label: 'Travel Trips'.tr)),
          _VerticalDivider(),
          Expanded(
              child:
                  _StatItem(value: '15', label: 'Bucket List'.tr)),
        ],
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    final menuItems = [
      _MenuItem(
          icon: Icons.person_outline_rounded,
          label: 'My Profile'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeEditProfile)),
      _MenuItem(
          icon: Icons.bookmark_outline_rounded,
          label: 'Bookmarked'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeFavorites)),
      _MenuItem(
          icon: Icons.flight_takeoff_rounded,
          label: 'Previous Trips'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeExplore)),
      _MenuItem(
          icon: Icons.notifications_outlined,
          label: 'Notifications'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeNotifications)),
      _MenuItem(
          icon: Icons.settings_outlined,
          label: 'Settings'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeSettings)),
      _MenuItem(
          icon: Icons.help_outline_rounded,
          label: 'Help & Support'.tr,
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeHelpSupport)),
      _MenuItem(
          icon: Icons.logout_rounded,
          label: 'Log Out'.tr,
          isDestructive: true,
          onTap: () {
            context.read<AuthProvider>().logout();
            Navigator.pushNamedAndRemoveUntil(
                context, AppConstants.routeSignIn, (_) => false);
          }),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
      child: Column(
        children: menuItems
            .map((item) => _MenuTile(item: item))
            .toList(),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTextStyles.headlineMedium
                .copyWith(color: AppColors.primary)),
        const SizedBox(height: 4),
        Text(label,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall),
      ],
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        width: 1, height: 40, color: AppColors.divider);
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });
}

class _MenuTile extends StatelessWidget {
  final _MenuItem item;

  const _MenuTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: item.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: item.isDestructive
                    ? AppColors.error.withOpacity(0.1)
                    : AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: item.isDestructive
                    ? AppColors.error
                    : AppColors.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 14),
            Text(
              item.label,
              style: AppTextStyles.titleSmall.copyWith(
                color: item.isDestructive
                    ? AppColors.error
                    : AppColors.textPrimary,
              ),
            ),
            const Spacer(),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}
