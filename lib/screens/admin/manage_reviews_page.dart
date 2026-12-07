import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/review_model.dart';

class ManageReviewsPage extends StatefulWidget {
  const ManageReviewsPage({Key? key}) : super(key: key);

  @override
  State<ManageReviewsPage> createState() => _ManageReviewsPageState();
}

class _ManageReviewsPageState extends State<ManageReviewsPage> {
  List<Review> _reviews = [];
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  void _loadReviews() {
    setState(() {
      _reviews = DummyData.reviews;
    });
  }

  void _filterReviews(String filter) {
    setState(() {
      _selectedFilter = filter;
      if (filter == 'All') {
        _reviews = DummyData.reviews;
      } else if (filter == 'High Rated') {
        _reviews = DummyData.reviews.where((r) => r.rating >= 4.0).toList();
      } else if (filter == 'Low Rated') {
        _reviews = DummyData.reviews.where((r) => r.rating < 3.0).toList();
      } else if (filter == 'Recent') {
        _reviews = List.from(DummyData.reviews)
          ..sort((a, b) => b.date.compareTo(a.date));
      }
    });
  }

  void _deleteReview(Review review) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.backgroundCard,
        title: const Text(
          'Delete Review',
          style: TextStyle(color: AppColors.textWhite),
        ),
        content: Text(
          'Are you sure you want to delete this review by ${review.userName}?',
          style: const TextStyle(color: AppColors.textLight),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.textGrey),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _reviews.remove(review);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Review deleted'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            // Filters
            _buildFilters(),

            // Reviews List
            Expanded(
              child: _buildReviewsList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primaryCyan,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Manage Reviews',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.titleFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_reviews.length} reviews',
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: AppConstants.smallFont,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final filters = ['All', 'Recent', 'High Rated', 'Low Rated'];

    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppConstants.mediumPadding),
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter == _selectedFilter;

          return GestureDetector(
            onTap: () => _filterReviews(filter),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primaryCyan : AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? AppColors.textWhite : AppColors.textGrey,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildReviewsList() {
    if (_reviews.isEmpty) {
      return const Center(
        child: Text(
          'No reviews found',
          style: TextStyle(color: AppColors.textGrey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _reviews.length,
      itemBuilder: (context, index) {
        final review = _reviews[index];
        return _buildReviewItem(review);
      },
    );
  }

  Widget _buildReviewItem(Review review) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primaryCyan.withOpacity(0.1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // User Info & Rating
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(review.userImage),
                backgroundColor: AppColors.primaryCyan.withOpacity(0.2),
              ),
              const SizedBox(width: 12),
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
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.amber.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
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

          // Actions
          Row(
            children: [
              // Likes
              Row(
                children: [
                  Icon(
                    Icons.thumb_up,
                    color: AppColors.primaryCyan.withOpacity(0.7),
                    size: 16,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${review.likes} likes',
                    style: TextStyle(
                      color: AppColors.textGrey.withOpacity(0.7),
                      fontSize: AppConstants.smallFont,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // Delete Button
              TextButton.icon(
                onPressed: () => _deleteReview(review),
                icon: const Icon(Icons.delete, color: AppColors.error, size: 18),
                label: const Text(
                  'Delete',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
