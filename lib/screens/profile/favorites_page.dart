import 'package:flutter/material.dart';
import '../../widgets/attraction_card.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/attraction_model.dart';
import '../../app_routes.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Attraction> _favoriteAttractions = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  void _loadFavorites() {
    // In real app, fetch from database
    // For now, get first 8 attractions as favorites
    final allAttractions = DummyData.getAllAttractions();
    _favoriteAttractions = allAttractions.take(8).map((attraction) {
      return attraction.copyWith(isFavorite: true);
    }).toList();
    
    setState(() {});
  }

  void _navigateToDetail(Attraction attraction) {
    Navigator.pushNamed(
      context,
      AppRoutes.attractionDetail,
      arguments: attraction.id,
    );
  }

  void _removeFavorite(Attraction attraction) {
    setState(() {
      _favoriteAttractions.removeWhere((a) => a.id == attraction.id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${attraction.name} removed from favorites'),
        backgroundColor: AppColors.backgroundCard,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        action: SnackBarAction(
          label: 'Undo',
          textColor: AppColors.primaryCyan,
          onPressed: () {
            setState(() {
              _favoriteAttractions.add(attraction);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              _buildHeader(),
              
              // Favorites List
              Expanded(
                child: _buildFavoritesList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Row(
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primaryCyan.withOpacity(0.2),
              ),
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
          
          // Title
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'My Favorites',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.titleFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_favoriteAttractions.length} saved places',
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: AppConstants.smallFont,
                  ),
                ),
              ],
            ),
          ),
          
          // Clear All Button (if favorites exist)
          if (_favoriteAttractions.isNotEmpty)
            TextButton(
              onPressed: () {
                _showClearAllDialog();
              },
              child: const Text(
                'Clear All',
                style: TextStyle(
                  color: AppColors.error,
                  fontSize: AppConstants.smallFont,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    if (_favoriteAttractions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.backgroundCard.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.favorite_border,
                size: 80,
                color: AppColors.textGrey.withOpacity(0.5),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'No favorites yet',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.7),
                fontSize: AppConstants.extraLargeFont,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'Start exploring and save your favorite places to visit them later',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textGrey.withOpacity(0.5),
                  fontSize: AppConstants.mediumFont,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 30),
            GestureDetector(
              onTap: () {
                // Navigate to home or explore
                Navigator.pop(context);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  gradient: AppColors.buttonGradient,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryCyan.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: const Text(
                  'Explore Now',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.mediumFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _favoriteAttractions.length,
      itemBuilder: (context, index) {
        final attraction = _favoriteAttractions[index];
        return AttractionCard(
          attraction: attraction,
          onTap: () => _navigateToDetail(attraction),
          onFavorite: () => _removeFavorite(attraction),
        );
      },
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.backgroundCard,
        title: const Text(
          'Clear All Favorites',
          style: TextStyle(color: AppColors.textWhite),
        ),
        content: const Text(
          'Are you sure you want to remove all favorites? This action cannot be undone.',
          style: TextStyle(color: AppColors.textLight),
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
              setState(() {
                _favoriteAttractions.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All favorites cleared'),
                  backgroundColor: AppColors.backgroundCard,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text(
              'Clear All',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
