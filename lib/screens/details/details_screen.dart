import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_constants.dart';
import '../../models/destination_model.dart';
import '../../providers/favorites_provider.dart';
import '../../components/custom_button.dart';

class DetailsScreen extends StatelessWidget {
  final DestinationModel destination;

  const DetailsScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 0.48;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: Stack(
        children: [
          // Hero image
          SizedBox(
            height: imageHeight,
            width: double.infinity,
            child: destination.imageUrl.startsWith('http')
              ? CachedNetworkImage(
                  imageUrl: destination.imageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      Container(color: AppColors.primary.withOpacity(0.1)),
                  errorWidget: (_, __, ___) =>
                      Container(color: AppColors.primary.withOpacity(0.1)),
                )
              : Image.file(
                  File(destination.imageUrl),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: AppColors.primary.withOpacity(0.1)),
                ),
          ),

          // Back button overlay
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.85),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back_ios_new_rounded,
                          size: 18, color: AppColors.textPrimary),
                    ),
                  ),
                  const Spacer(),
                  Consumer<FavoritesProvider>(
                    builder: (_, favProvider, __) {
                      final isFav = favProvider.isFavorite(destination.id);
                      return GestureDetector(
                        onTap: () => favProvider.toggleFavorite(destination),
                        child: Container(
                          width: 40,
                          height: 40,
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
                            size: 20,
                            color: isFav
                                ? AppColors.textWhite
                                : AppColors.textPrimary,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // White bottom sheet
          DraggableScrollableSheet(
            initialChildSize: 0.60,
            minChildSize: 0.55,
            maxChildSize: 0.95,
            builder: (_, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Drag handle
                      Center(
                        child: Container(
                          width: 40,
                          height: 4,
                          margin: const EdgeInsets.only(top: 12, bottom: 20),
                          decoration: BoxDecoration(
                            color: AppColors.divider,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Name and price row
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(destination.name,
                                          style:
                                              AppTextStyles.headlineMedium),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          const Icon(
                                              Icons.location_on_rounded,
                                              color: AppColors.primary,
                                              size: 14),
                                          const SizedBox(width: 4),
                                          Text(destination.location,
                                              style: AppTextStyles.bodySmall
                                                  .copyWith(fontSize: 13)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '\$${destination.price.toStringAsFixed(0)}',
                                      style: AppTextStyles.headlineMedium
                                          .copyWith(color: AppColors.primary),
                                    ),
                                    Text('per person',
                                        style: AppTextStyles.bodySmall),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Rating row
                            Row(
                              children: [
                                ...List.generate(
                                    5,
                                    (i) => Icon(
                                          i < destination.rating.floor()
                                              ? Icons.star_rounded
                                              : Icons.star_outline_rounded,
                                          color: AppColors.star,
                                          size: 18,
                                        )),
                                const SizedBox(width: 8),
                                Text(
                                  destination.rating.toString(),
                                  style: AppTextStyles.titleSmall,
                                ),
                                Text(
                                  ' (${destination.reviewCount} reviews)',
                                  style: AppTextStyles.bodySmall,
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Distance and stats
                            Row(
                              children: [
                                _StatChip(
                                  icon: Icons.route_rounded,
                                  label: destination.distance,
                                ),
                                const SizedBox(width: 12),
                                _StatChip(
                                  icon: Icons.timer_outlined,
                                  label: '3 Days',
                                ),
                                const SizedBox(width: 12),
                                _StatChip(
                                  icon: Icons.group_outlined,
                                  label: '50+ Joined',
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),

                            // Description
                            Text('About Destination',
                                style: AppTextStyles.headlineSmall),
                            const SizedBox(height: 10),
                            _ExpandableText(text: destination.description),
                            const SizedBox(height: 20),

                            // Gallery
                            Text('Gallery',
                                style: AppTextStyles.headlineSmall),
                            const SizedBox(height: 12),
                            SizedBox(
                              height: 80,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: destination.galleryImages.length + 1,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (_, i) {
                                  if (i == 0) {
                                    return GestureDetector(
                                      onTap: () => Navigator.pushNamed(
                                          context, AppConstants.routeMapView,
                                          arguments: destination),
                                      child: Container(
                                        width: 80,
                                        decoration: BoxDecoration(
                                          color: AppColors.primary
                                              .withOpacity(0.1),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border: Border.all(
                                              color: AppColors.primary,
                                              width: 1.5),
                                        ),
                                        child: const Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(Icons.map_rounded,
                                                color: AppColors.primary,
                                                size: 24),
                                            SizedBox(height: 4),
                                            Text('Map',
                                                style: TextStyle(
                                                    color: AppColors.primary,
                                                    fontSize: 11,
                                                    fontWeight:
                                                        FontWeight.w600)),
                                          ],
                                        ),
                                      ),
                                    );
                                  }
                                  final imgUrl =
                                      destination.galleryImages[i - 1];
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: CachedNetworkImage(
                                      imageUrl: imgUrl,
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      placeholder: (_, __) => Container(
                                        color:
                                            AppColors.primary.withOpacity(0.1),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 28),

                            // Book Now button
                            CustomButton(
                              text: 'Book Now',
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Booking ${destination.name}...'),
                                    backgroundColor: AppColors.primary,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.tagBlue,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.tagBlueBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primary, size: 14),
          const SizedBox(width: 5),
          Text(label,
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
                fontSize: 11,
              )),
        ],
      ),
    );
  }
}

class _ExpandableText extends StatefulWidget {
  final String text;

  const _ExpandableText({required this.text});

  @override
  State<_ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<_ExpandableText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          style: AppTextStyles.bodyMedium,
          maxLines: _expanded ? null : 3,
          overflow: _expanded ? null : TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Text(
            _expanded ? 'Show Less' : 'Read More',
            style: AppTextStyles.labelLarge.copyWith(fontSize: 13),
          ),
        ),
      ],
    );
  }
}
