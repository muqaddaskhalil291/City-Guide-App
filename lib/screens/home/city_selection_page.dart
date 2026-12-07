import 'package:flutter/material.dart';
import '../../widgets/city_card.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/city_model.dart';
import '../../app_routes.dart';

class CitySelectionPage extends StatefulWidget {
  const CitySelectionPage({Key? key}) : super(key: key);

  @override
  State<CitySelectionPage> createState() => _CitySelectionPageState();
}

class _CitySelectionPageState extends State<CitySelectionPage> {
  String _searchQuery = '';
  List<City> _filteredCities = DummyData.cities;

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredCities = DummyData.cities;
      } else {
        _filteredCities = DummyData.cities.where((city) {
          return city.name.toLowerCase().contains(query.toLowerCase()) ||
              city.country.toLowerCase().contains(query.toLowerCase()) ||
              city.description.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
  }

  void _navigateToCityAttractions(String cityId) {
    Navigator.pushNamed(
      context,
      AppRoutes.attractionsList,
      arguments: cityId,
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
              
              // Search Bar
              _buildSearchBar(),
              
              // Cities List
              Expanded(
                child: _buildCitiesList(),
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
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select City',
                style: TextStyle(
                  color: AppColors.textWhite,
                  fontSize: AppConstants.titleFont,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Choose your destination',
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: AppConstants.smallFont,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppConstants.mediumPadding,
        vertical: AppConstants.smallPadding,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(AppConstants.mediumRadius),
        border: Border.all(
          color: AppColors.primaryCyan.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryCyan.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        onChanged: _onSearchChanged,
        style: const TextStyle(
          color: AppColors.textWhite,
          fontSize: AppConstants.mediumFont,
        ),
        decoration: InputDecoration(
          hintText: 'Search cities...',
          hintStyle: TextStyle(
            color: AppColors.textGrey.withOpacity(0.5),
          ),
          border: InputBorder.none,
          icon: const Icon(
            Icons.search,
            color: AppColors.primaryCyan,
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(
                    Icons.clear,
                    color: AppColors.textGrey,
                  ),
                  onPressed: () {
                    _onSearchChanged('');
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildCitiesList() {
    if (_filteredCities.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.location_off,
              size: 80,
              color: AppColors.textGrey.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'No cities found',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.7),
                fontSize: AppConstants.largeFont,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try searching with different keywords',
              style: TextStyle(
                color: AppColors.textGrey.withOpacity(0.5),
                fontSize: AppConstants.smallFont,
              ),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      children: [
        // Featured Cities Section
        if (_searchQuery.isEmpty) ...[
          const Text(
            'Featured Cities',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppConstants.extraLargeFont,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          
          ..._filteredCities
              .where((city) => city.isFeatured)
              .map((city) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: CityCard(
                      city: city,
                      onTap: () => _navigateToCityAttractions(city.id),
                    ),
                  ))
              .toList(),
          
          const SizedBox(height: 20),
          
          const Text(
            'All Cities',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppConstants.extraLargeFont,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
        ],
        
        // All Cities
        ..._filteredCities
            .where((city) => !city.isFeatured || _searchQuery.isNotEmpty)
            .map((city) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CityCard(
                    city: city,
                    onTap: () => _navigateToCityAttractions(city.id),
                  ),
                ))
            .toList(),
      ],
    );
  }
}
