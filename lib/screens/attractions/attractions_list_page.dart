import 'package:flutter/material.dart';
import '../../widgets/attraction_card.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/attraction_model.dart';
import '../../models/city_model.dart';
import '../../app_routes.dart';

class AttractionsListPage extends StatefulWidget {
  final String cityId;

  const AttractionsListPage({
    Key? key,
    required this.cityId,
  }) : super(key: key);

  @override
  State<AttractionsListPage> createState() => _AttractionsListPageState();
}

class _AttractionsListPageState extends State<AttractionsListPage> {
  String _selectedCategory = 'All';
  String _sortBy = 'rating'; // rating, name, reviews
  List<Attraction> _filteredAttractions = [];
  City? _city;

  final List<String> _categories = [
    'All',
    'Restaurant',
    'Museum',
    'Beach',
    'Historical Site',
    'Religious Site',
    'Park',
    'Entertainment',
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    // Get city
    _city = DummyData.cities.firstWhere(
      (city) => city.id == widget.cityId,
      orElse: () => DummyData.cities.first,
    );

    // Get attractions for this city
    _filteredAttractions = DummyData.getAttractionsByCity(widget.cityId);
    _applyFilters();
  }

  void _applyFilters() {
    setState(() {
      var attractions = DummyData.getAttractionsByCity(widget.cityId);

      // Filter by category
      if (_selectedCategory != 'All') {
        attractions = attractions
            .where((a) => a.category == _selectedCategory)
            .toList();
      }

      // Sort
      switch (_sortBy) {
        case 'rating':
          attractions.sort((a, b) => b.rating.compareTo(a.rating));
          break;
        case 'name':
          attractions.sort((a, b) => a.name.compareTo(b.name));
          break;
        case 'reviews':
          attractions.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
          break;
      }

      _filteredAttractions = attractions;
    });
  }

  void _navigateToDetail(Attraction attraction) {
    Navigator.pushNamed(
      context,
      AppRoutes.attractionDetail,
      arguments: attraction.id,
    );
  }

  void _toggleFavorite(Attraction attraction) {
    setState(() {
      // In real app, update in database
      // For now, just update locally
    });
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

              // Categories
              _buildCategories(),

              // Sort Options
              _buildSortOptions(),

              // Attractions List
              Expanded(
                child: _buildAttractionsList(),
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

          // City Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _city?.name ?? 'Attractions',
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.titleFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_filteredAttractions.length} places to explore',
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

  Widget _buildCategories() {
    return Container(
      height: 50,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.mediumPadding,
        ),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = category == _selectedCategory;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
              _applyFilters();
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primaryCyan
                    : AppColors.backgroundCard,
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryCyan
                           // ignore: deprecated_member_use
                      : AppColors.primaryCyan.withOpacity(0.2),
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                               // ignore: deprecated_member_use
                          color: AppColors.primaryCyan.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Text(
                category,
                style: TextStyle(
                  color:
                      isSelected ? AppColors.textWhite : AppColors.textLight,
                  fontSize: AppConstants.smallFont,
                  fontWeight:
                      isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSortOptions() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.mediumPadding,
        vertical: 8,
      ),
      child: Row(
        children: [
          Text(
            'Sort by:',
            style: TextStyle(
              color: AppColors.textLight.withOpacity(0.7),
              fontSize: AppConstants.smallFont,
            ),
          ),
          const SizedBox(width: 12),
          _buildSortChip('Rating', 'rating'),
          const SizedBox(width: 8),
          _buildSortChip('Name', 'name'),
          const SizedBox(width: 8),
          _buildSortChip('Reviews', 'reviews'),
        ],
      ),
    );
  }

  Widget _buildSortChip(String label, String value) {
    final isSelected = _sortBy == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _sortBy = value;
        });
        _applyFilters();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryCyan.withOpacity(0.2)
              : AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryCyan
                : AppColors.primaryCyan.withOpacity(0.2),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.primaryCyan : AppColors.textGrey,
            fontSize: AppConstants.smallFont,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildAttractionsList() {
    if (_filteredAttractions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 80,
              color: AppColors.textGrey.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No attractions found',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.7),
                fontSize: AppConstants.largeFont,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try selecting a different category',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.5),
                fontSize: AppConstants.smallFont,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _filteredAttractions.length,
      itemBuilder: (context, index) {
        final attraction = _filteredAttractions[index];
        return AttractionCard(
          attraction: attraction,
          onTap: () => _navigateToDetail(attraction),
          onFavorite: () => _toggleFavorite(attraction),
        );
      },
    );
  }
}
