import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_constants.dart';
import '../../models/destination_model.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/destination_provider.dart';
import '../../providers/auth_provider.dart';
import '../../config/app_language.dart';
import '../../providers/settings_provider.dart';
import 'dart:io';
import '../../components/banner_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'All';
  final List<String> _categories = [
    'All', 'Mountains', 'Islands', 'Lakes', 'Waterfalls', 'Volcanoes'
  ];

  List<DestinationModel> get _filteredDestinations {
    final destinations = context.watch<DestinationProvider>().destinations;
    if (_selectedCategory == 'All') return destinations;
    return destinations
        .where((d) => d.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<SettingsProvider>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildSearchBar()),
            SliverToBoxAdapter(child: _buildCategories()),
            const SliverToBoxAdapter(child: BannerSlider()),
            SliverToBoxAdapter(child: _buildBestDestinationHeader()),
            SliverToBoxAdapter(child: _buildDestinationList()),
            SliverToBoxAdapter(child: _buildPopularSection()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, AppConstants.routeAddTravel),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: Text('Add Travel'.tr, style: AppTextStyles.labelLarge.copyWith(color: Colors.white)),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Consumer<AuthProvider>(
            builder: (context, auth, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Good Morning! 👋', style: AppTextStyles.bodySmall),
                  const SizedBox(height: 2),
                  Text(auth.name.isEmpty ? 'Alex Johnson' : auth.name, style: AppTextStyles.headlineMedium),
                ],
              );
            },
          ),
          const Spacer(),
          Stack(
            children: [
              GestureDetector(
                onTap: () => Navigator.pushNamed(
                    context, AppConstants.routeNotifications),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                  child: Icon(Icons.notifications_outlined,
                      color: AppColors.textPrimary, size: 22),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Consumer<AuthProvider>(
            builder: (context, auth, child) {
              return CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                backgroundImage: auth.profileImage.isNotEmpty
                    ? FileImage(File(auth.profileImage)) as ImageProvider
                    : const CachedNetworkImageProvider('https://i.pravatar.cc/100?img=11'),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppConstants.routeSearch),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.search_rounded,
                color: AppColors.textHint, size: 22),
            SizedBox(width: 10),
            Text('Search destinations, places...'.tr,
                style: AppTextStyles.bodyMedium
                    .copyWith(color: AppColors.textHint)),
          ],
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final cat = _categories[i];
          final isSelected = cat == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.inputBorder,
                ),
              ),
              child: Text(
                cat,
                style: AppTextStyles.labelSmall.copyWith(
                  color: isSelected
                      ? AppColors.textWhite
                      : AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBestDestinationHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Row(
        children: [
          Text('Popular Destinations'.tr, style: AppTextStyles.headlineSmall),
          const Spacer(),
          GestureDetector(
            onTap: () =>
                Navigator.pushNamed(context, AppConstants.routeExplore),
            child: Text('See All'.tr,
                style: AppTextStyles.labelLarge.copyWith(fontSize: 13)),
          ),
        ],
      ),
    );
  }

  Widget _buildDestinationList() {
    final items = _filteredDestinations;
    return SizedBox(
      height: 260,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (_, i) => DestinationCard(destination: items[i]),
      ),
    );
  }

  Widget _buildPopularSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Popular Places'.tr, style: AppTextStyles.headlineSmall),
              const Spacer(),
              GestureDetector(
                onTap: () =>
                    Navigator.pushNamed(context, AppConstants.routeExplore),
                child: Text('See All'.tr,
                    style: AppTextStyles.labelLarge.copyWith(fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...context.watch<DestinationProvider>().destinations.take(3).map((d) => _PopularTile(destination: d)),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Destination Card Widget
// ──────────────────────────────────────────────────────────────────────────────
class DestinationCard extends StatelessWidget {
  final DestinationModel destination;

  const DestinationCard({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoritesProvider>(
      builder: (context, favProvider, _) {
        final isFav = favProvider.isFavorite(destination.id);
        return GestureDetector(
          onTap: () => Navigator.pushNamed(
              context, AppConstants.routeDetails,
              arguments: destination),
          child: Container(
            width: 190,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  // Image
                  destination.imageUrl.startsWith('http') 
                  ? CachedNetworkImage(
                      imageUrl: destination.imageUrl,
                      width: 190,
                      height: 260,
                      fit: BoxFit.cover,
                      placeholder: (_, __) => Container(
                        color: AppColors.primary.withOpacity(0.1),
                        child: const Center(
                            child: CircularProgressIndicator(
                                color: AppColors.primary, strokeWidth: 2)),
                      ),
                      errorWidget: (_, __, ___) => Container(
                          color: AppColors.primary.withOpacity(0.1),
                          child: const Icon(Icons.landscape_rounded,
                              color: AppColors.primary, size: 50)),
                    )
                  : Image.file(
                      File(destination.imageUrl),
                      width: 190,
                      height: 260,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                          color: AppColors.primary.withOpacity(0.1),
                          child: const Icon(Icons.broken_image_rounded,
                              color: AppColors.primary, size: 50)),
                    ),

                  // Gradient overlay
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.7),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Bookmark button (top right)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: GestureDetector(
                      onTap: () =>
                          favProvider.toggleFavorite(destination),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isFav
                              ? AppColors.primary
                              : Colors.white.withOpacity(0.85),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFav
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: isFav
                              ? AppColors.textWhite
                              : AppColors.textPrimary,
                          size: 18,
                        ),
                      ),
                    ),
                  ),

                  // Rating badge (top left)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: AppColors.star, size: 14),
                          const SizedBox(width: 3),
                          Text(
                            destination.rating.toString(),
                            style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom content
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Overlapping avatars + joined count
                        Row(
                          children: [
                            _OverlapAvatars(),
                            const SizedBox(width: 6),
                            Text('+50 joined',
                                style: AppTextStyles.bodySmall.copyWith(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500)),
                          ],
                        ),
                        const SizedBox(height: 6),

                        Text(
                          destination.name,
                          style: AppTextStyles.titleMedium.copyWith(
                              color: AppColors.textWhite),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),

                        Row(
                          children: [
                            const Icon(Icons.location_on_rounded,
                                color: Colors.white70, size: 12),
                            const SizedBox(width: 2),
                            Expanded(
                              child: Text(
                                destination.location,
                                style: AppTextStyles.bodySmall.copyWith(
                                    color: Colors.white70, fontSize: 10),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Text(
                              '\$${destination.price.toStringAsFixed(0)}',
                              style: AppTextStyles.titleSmall.copyWith(
                                  color: AppColors.textWhite,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _OverlapAvatars extends StatelessWidget {
  final List<String> urls = AppConstants.avatarUrls;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      height: 22,
      child: Stack(
        children: [
          for (int i = 0; i < 3; i++)
            Positioned(
              left: i * 16.0,
              child: CircleAvatar(
                radius: 11,
                backgroundColor: AppColors.surface,
                child: CircleAvatar(
                  radius: 9.5,
                  backgroundImage: CachedNetworkImageProvider(urls[i]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ──────────────────────────────────────────────────────────────────────────────
// Popular Trip Tile
// ──────────────────────────────────────────────────────────────────────────────
class _PopularTile extends StatelessWidget {
  final DestinationModel destination;

  const _PopularTile({required this.destination});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppConstants.routeDetails,
          arguments: destination),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: destination.imageUrl.startsWith('http') 
                ? CachedNetworkImage(
                    imageUrl: destination.imageUrl,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: AppColors.primary.withOpacity(0.1),
                    ),
                    errorWidget: (_, __, ___) =>
                        Container(color: AppColors.primary.withOpacity(0.1)),
                  )
                : Image.file(
                    File(destination.imageUrl),
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        Container(color: AppColors.primary.withOpacity(0.1)),
                  ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(destination.name,
                      style: AppTextStyles.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on_rounded,
                          color: AppColors.textHint, size: 12),
                      SizedBox(width: 2),
                      Text(destination.location,
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded,
                          color: AppColors.star, size: 14),
                      const SizedBox(width: 2),
                      Text(destination.rating.toString(),
                          style: AppTextStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                      Text(' (${destination.reviewCount})',
                          style: AppTextStyles.bodySmall),
                    ],
                  ),
                ],
              ),
            ),
            Text(
              '\$${destination.price.toStringAsFixed(0)}',
              style: AppTextStyles.titleMedium
                  .copyWith(color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
