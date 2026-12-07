import 'package:flutter/material.dart';
import '../models/review_model.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';

class ReviewCard extends StatelessWidget {
  final Review review;
  final VoidCallback? onLike;

  const ReviewCard({
    Key? key,
    required this.review,
    this.onLike,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppConstants.mediumPadding),
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(AppConstants.mediumRadius),
        border: Border.all(
          color: AppColors.primaryCyan.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info Row
          Row(
            children: [
              // User Avatar
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(review.userImage),
                backgroundColor: AppColors.primaryCyan.withOpacity(0.2),
                onBackgroundImageError: (exception, stackTrace) {},
                child: review.userImage.isEmpty
                    ? const Icon(
                        Icons.person,
                        color: AppColors.primaryCyan,
                        size: 20,
                      )
                    : null,
              ),
              const SizedBox(width: 12),
              
              // User Name and Date
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.mediumFont,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      review.timeAgo,
                      style: TextStyle(
                        color: AppColors.textGrey.withOpacity(0.7),
                        fontSize: AppConstants.smallFont,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Rating
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.amber.withOpacity(0.3),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      review.rating.toStringAsFixed(1),
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.smallFont,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
          // Review Comment
          Text(
            review.comment,
            style: TextStyle(
              color: AppColors.textLight.withOpacity(0.9),
              fontSize: AppConstants.mediumFont,
              height: 1.5,
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Like Button
          Row(
            children: [
              GestureDetector(
                onTap: onLike,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: review.isLiked
                        ? AppColors.primaryCyan.withOpacity(0.2)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: review.isLiked
                          ? AppColors.primaryCyan
                          : AppColors.textGrey.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        review.isLiked
                            ? Icons.thumb_up
                            : Icons.thumb_up_outlined,
                        color: review.isLiked
                            ? AppColors.primaryCyan
                            : AppColors.textGrey,
                        size: 16,
                      ),
                      if (review.likes > 0) ...[
                        const SizedBox(width: 6),
                        Text(
                          review.likes.toString(),
                          style: TextStyle(
                            color: review.isLiked
                                ? AppColors.primaryCyan
                                : AppColors.textGrey,
                            fontSize: AppConstants.smallFont,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
