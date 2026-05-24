import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../models/destination_model.dart';
import '../../components/custom_button.dart';

class MapViewScreen extends StatelessWidget {
  final DestinationModel destination;

  const MapViewScreen({super.key, required this.destination});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map background (simulated with a tiled pattern)
          Positioned.fill(
            child: Image.network(
              'https://api.mapbox.com/styles/v1/mapbox/outdoors-v12/static/${_getLon()},${_getLat()},12,0/800x1200@2x?access_token=pk.placeholder',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildFakeMap(),
            ),
          ),

          // Back button
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Icon(Icons.arrow_back_ios_new_rounded,
                      size: 18, color: AppColors.textPrimary),
                ),
              ),
            ),
          ),

          // Custom pin marker
          Positioned(
            top: MediaQuery.of(context).size.height * 0.38,
            left: 0,
            right: 0,
            child: Center(child: _MapMarker(destination: destination)),
          ),

          // Bottom summary card
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _BottomSummaryCard(destination: destination),
          ),
        ],
      ),
    );
  }

  double _getLon() => 106.8 + destination.id.hashCode % 10 * 0.01;
  double _getLat() => -6.2 + destination.id.hashCode % 10 * 0.01;

  Widget _buildFakeMap() {
    return Container(
      color: const Color(0xFFE8F0E8),
      child: CustomPaint(
        painter: _MapPainter(),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(0.7)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    final gridPaint = Paint()
      ..color = Colors.green.withOpacity(0.06)
      ..style = PaintingStyle.fill;

    // Draw grid blocks simulating city map
    for (double x = 0; x < size.width; x += 80) {
      for (double y = 0; y < size.height; y += 80) {
        canvas.drawRect(
          Rect.fromLTWH(x + 5, y + 5, 70, 70),
          gridPaint,
        );
      }
    }

    // Draw roads
    for (double x = 0; x < size.width; x += 80) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), roadPaint);
    }
    for (double y = 0; y < size.height; y += 80) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), roadPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _MapMarker extends StatelessWidget {
  final DestinationModel destination;

  const _MapMarker({required this.destination});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.4),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: destination.imageUrl,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  placeholder: (_, __) =>
                      Container(color: Colors.white24, width: 48, height: 48),
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  destination.distance,
                  style: AppTextStyles.titleSmall
                      .copyWith(color: AppColors.textWhite),
                ),
              ),
            ],
          ),
        ),
        CustomPaint(
          size: const Size(16, 10),
          painter: _TrianglePainter(),
        ),
      ],
    );
  }
}

class _TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.primary;
    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..lineTo(0, 0)
      ..lineTo(size.width, 0)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BottomSummaryCard extends StatelessWidget {
  final DestinationModel destination;

  const _BottomSummaryCard({required this.destination});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: destination.imageUrl,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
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
                        const Icon(Icons.location_on_rounded,
                            color: AppColors.primary, size: 13),
                        Text(destination.location,
                            style: AppTextStyles.bodySmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded,
                            color: AppColors.star, size: 14),
                        Text(' ${destination.rating}',
                            style: AppTextStyles.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary)),
                      ],
                    ),
                  ],
                ),
              ),
              Text(
                '\$${destination.price.toStringAsFixed(0)}',
                style: AppTextStyles.headlineSmall
                    .copyWith(color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomButton(
            text: 'Get Directions',
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.directions_rounded,
                color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
