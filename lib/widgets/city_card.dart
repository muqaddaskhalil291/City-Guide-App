import 'package:flutter/material.dart';
import '../models/city_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class CityCard extends StatelessWidget {
  final City city;
  final VoidCallback onTap;
  final bool isFeatured;

  const CityCard({
    Key? key,
    required this.city,
    required this.onTap,
    this.isFeatured = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: isFeatured ? AppConstants.mediumPadding : 0,
          vertical: AppConstants.smallPadding,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.largeRadius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.backgroundCard,
              AppColors.backgroundCard.withOpacity(0.8),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryCyan.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: isFeatured ? _buildFeaturedCard() : _buildRegularCard(),
      ),
    );
  }

  Widget _buildFeaturedCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.largeRadius),
      child: Container(
        height: 220,
        width: 320,
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.network(
                city.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.backgroundDark,
                    child: const Icon(
                      Icons.location_city,
                      size: 60,
                      color: AppColors.primaryCyan,
                    ),
                  );
                },
              ),
            ),
            
            // Gradient Overlay
            Positioned.fill(
              child: Container(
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
            
            // Content
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.mediumPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // City Name
                    Text(
                      city.name,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.titleFont,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    
                    // Country
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.primaryCyan,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          city.country,
                          style: TextStyle(
                            color: AppColors.textLight.withOpacity(0.9),
                            fontSize: AppConstants.smallFont,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    // Rating and Attractions
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          city.rating.toString(),
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: AppConstants.smallFont,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.attractions,
                          color: AppColors.primaryCyan,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${city.attractionCount} places',
                          style: TextStyle(
                            color: AppColors.textLight.withOpacity(0.9),
                            fontSize: AppConstants.smallFont,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Featured Badge
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryCyan,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryCyan.withOpacity(0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: const Text(
                  'Featured',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRegularCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.largeRadius),
      child: Container(
        height: 140,
        child: Row(
          children: [
            // Image
            Container(
              width: 120,
              child: Image.network(
                city.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: AppColors.backgroundDark,
                    child: const Icon(
                      Icons.location_city,
                      size: 40,
                      color: AppColors.primaryCyan,
                    ),
                  );
                },
              ),
            ),
            
            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.mediumPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // City Name
                    Text(
                      city.name,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.largeFont,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    
                    // Country
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.primaryCyan,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          city.country,
                          style: TextStyle(
                            color: AppColors.textLight.withOpacity(0.7),
                            fontSize: AppConstants.smallFont,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    
                    // Rating and Attractions
                    Row(
                      children: [
                        const Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          city.rating.toString(),
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: AppConstants.smallFont,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${city.attractionCount} places',
                          style: TextStyle(
                            color: AppColors.textLight.withOpacity(0.7),
                            fontSize: AppConstants.smallFont,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Arrow Icon
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                Icons.arrow_forward_ios,
                color: AppColors.primaryCyan.withOpacity(0.7),
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
