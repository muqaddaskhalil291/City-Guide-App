import 'package:flutter/material.dart';
import '../models/attraction_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class AttractionCard extends StatelessWidget {
  final Attraction attraction;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const AttractionCard({
    super.key,
    required this.attraction,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(AppConstants.mediumPadding),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                attraction.name,
                style: const TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppConstants.largeFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.favorite_border,
                  color: AppColors.primaryCyan),
              onPressed: onFavorite,
            ),
          ],
        ),
      ),
    );
  }
}
