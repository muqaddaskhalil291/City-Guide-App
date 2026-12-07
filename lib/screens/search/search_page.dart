import 'package:flutter/material.dart';
import '../../widgets/city_card.dart';
import '../../widgets/attraction_card.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/city_model.dart';
import '../../models/attraction_model.dart';
import '../../models/search_history_model.dart';
import '../../app_routes.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> with SingleTickerProviderStateMixin {
  final _searchController = TextEditingController();
  late TabController _tabController;
  
  List<City> _cityResults = [];
  List<Attraction> _attractionResults = [];
  List<SearchHistory> _searchHistory = [];
  // String _currentTab = 'All';
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadSearchHistory();
    _loadPopularSearches();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _loadSearchHistory() {
    // In real app, load from local storage
    _searchHistory = [
      SearchHistory(
        id: '1',
        query: 'Karachi beaches',
        searchedAt: DateTime.now().subtract(const Duration(hours: 2)),
        type: 'attraction',
      ),
      SearchHistory(
        id: '2',
        query: 'Lahore',
        searchedAt: DateTime.now().subtract(const Duration(days: 1)),
        type: 'city',
      ),
      SearchHistory(
        id: '3',
        query: 'Museums',
        searchedAt: DateTime.now().subtract(const Duration(days: 3)),
        type: 'general',
      ),
      SearchHistory(
        id: '4',
        query: 'Faisal Mosque',
        searchedAt: DateTime.now().subtract(const Duration(days: 5)),
        type: 'attraction',
      ),
    ];
  }

  void _loadPopularSearches() {
    // Popular searches - could come from backend
  }

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _isSearching = false;
        _cityResults = [];
        _attractionResults = [];
      });
      return;
    }

    setState(() {
      _isSearching = true;
      
      // Search in cities
      _cityResults = DummyData.cities.where((city) {
        return city.name.toLowerCase().contains(query.toLowerCase()) ||
            city.description.toLowerCase().contains(query.toLowerCase()) ||
            city.country.toLowerCase().contains(query.toLowerCase());
      }).toList();

      // Search in attractions
      _attractionResults = DummyData.searchAttractions(query);
    });

    // Add to search history
    _addToHistory(query);
  }

  void _addToHistory(String query) {
    // In real app, save to local storage
    final newSearch = SearchHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      query: query,
      searchedAt: DateTime.now(),
      type: 'general',
    );

    setState(() {
      _searchHistory.removeWhere((item) => item.query.toLowerCase() == query.toLowerCase());
      _searchHistory.insert(0, newSearch);
      if (_searchHistory.length > 10) {
        _searchHistory = _searchHistory.take(10).toList();
      }
    });
  }

  void _clearHistory() {
    setState(() {
      _searchHistory.clear();
    });
  }

  void _removeHistoryItem(SearchHistory item) {
    setState(() {
      _searchHistory.remove(item);
    });
  }

  void _navigateToCityAttractions(String cityId) {
    Navigator.pushNamed(
      context,
      AppRoutes.attractionsList,
      arguments: cityId,
    );
  }

  void _navigateToAttractionDetail(String attractionId) {
    Navigator.pushNamed(
      context,
      AppRoutes.attractionDetail,
      arguments: attractionId,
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
              // Search Bar
              _buildSearchBar(),

              // Content
              Expanded(
                child: _isSearching
                    ? _buildSearchResults()
                    : _buildSearchHome(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(AppConstants.largeRadius),
          border: Border.all(
            color: AppColors.primaryCyan.withOpacity(0.3),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryCyan.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: _performSearch,
          style: const TextStyle(
            color: AppColors.textWhite,
            fontSize: AppConstants.mediumFont,
          ),
          decoration: InputDecoration(
            hintText: 'Search cities, attractions...',
            hintStyle: TextStyle(
              color: AppColors.textGrey.withOpacity(0.5),
            ),
            border: InputBorder.none,
            icon: const Icon(
              Icons.search,
              color: AppColors.primaryCyan,
              size: 24,
            ),
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      Icons.clear,
                      color: AppColors.textGrey,
                    ),
                    onPressed: () {
                      _searchController.clear();
                      _performSearch('');
                    },
                  )
                : null,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchHome() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recent Searches
          if (_searchHistory.isNotEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Searches',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.extraLargeFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: _clearHistory,
                  child: const Text(
                    'Clear All',
                    style: TextStyle(
                      color: AppColors.primaryCyan,
                      fontSize: AppConstants.smallFont,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._searchHistory.map((item) => _buildHistoryItem(item)).toList(),
            const SizedBox(height: 24),
          ],

          // Popular Searches
          const Text(
            'Popular Searches',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppConstants.extraLargeFont,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildPopularSearches(),

          const SizedBox(height: 24),

          // Browse by Category
          const Text(
            'Browse by Category',
            style: TextStyle(
              color: AppColors.textWhite,
              fontSize: AppConstants.extraLargeFont,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          _buildCategories(),
        ],
      ),
    );
  }

  Widget _buildHistoryItem(SearchHistory item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {
          _searchController.text = item.query;
          _performSearch(item.query);
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primaryCyan.withOpacity(0.1),
            ),
          ),
          child: Row(
            children: [
              Icon(
                _getIconForType(item.type),
                color: AppColors.primaryCyan,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.query,
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.mediumFont,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.timeAgo,
                      style: TextStyle(
                        color: AppColors.textGrey.withOpacity(0.6),
                        fontSize: AppConstants.smallFont,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.close,
                  color: AppColors.textGrey.withOpacity(0.5),
                  size: 18,
                ),
                onPressed: () => _removeHistoryItem(item),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getIconForType(String type) {
    switch (type) {
      case 'city':
        return Icons.location_city;
      case 'attraction':
        return Icons.attractions;
      default:
        return Icons.history;
    }
  }

  Widget _buildPopularSearches() {
    final popularSearches = [
      'Beaches',
      'Museums',
      'Historical Sites',
      'Restaurants',
      'Parks',
      'Hotels',
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: popularSearches.map((search) {
        return GestureDetector(
          onTap: () {
            _searchController.text = search;
            _performSearch(search);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.primaryCyan.withOpacity(0.3),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.trending_up,
                  color: AppColors.primaryCyan,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  search,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.smallFont,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {'name': 'Restaurants', 'icon': Icons.restaurant, 'color': Colors.orange},
      {'name': 'Hotels', 'icon': Icons.hotel, 'color': Colors.blue},
      {'name': 'Parks', 'icon': Icons.park, 'color': Colors.green},
      {'name': 'Museums', 'icon': Icons.museum, 'color': Colors.brown},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.5,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return GestureDetector(
          onTap: () {
            _searchController.text = category['name'] as String;
            _performSearch(category['name'] as String);
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.backgroundCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (category['color'] as Color).withOpacity(0.3),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  category['icon'] as IconData,
                  color: category['color'] as Color,
                  size: 32,
                ),
                const SizedBox(height: 8),
                Text(
                  category['name'] as String,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.mediumFont,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchResults() {
    final totalResults = _cityResults.length + _attractionResults.length;

    if (totalResults == 0) {
      return _buildNoResults();
    }

    return Column(
      children: [
        // Results Count
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.mediumPadding,
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '$totalResults results found',
              style: TextStyle(
                color: AppColors.textLight.withOpacity(0.7),
                fontSize: AppConstants.smallFont,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Tabs
        Container(
          height: 45,
          margin: const EdgeInsets.symmetric(
            horizontal: AppConstants.mediumPadding,
          ),
          decoration: BoxDecoration(
            color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(25),
          ),
          child: TabBar(
            controller: _tabController,
            indicator: BoxDecoration(
              color: AppColors.primaryCyan,
              borderRadius: BorderRadius.circular(25),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: AppColors.textWhite,
            unselectedLabelColor: AppColors.textGrey,
            tabs: [
              Tab(text: 'All ($totalResults)'),
              Tab(text: 'Cities (${_cityResults.length})'),
              Tab(text: 'Attractions (${_attractionResults.length})'),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Results List
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildAllResults(),
              _buildCityResults(),
              _buildAttractionResults(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAllResults() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_cityResults.isNotEmpty) ...[
            const Text(
              'Cities',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: AppConstants.largeFont,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ..._cityResults.map((city) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CityCard(
                city: city,
                onTap: () => _navigateToCityAttractions(city.id),
              ),
            )).toList(),
            const SizedBox(height: 20),
          ],
          if (_attractionResults.isNotEmpty) ...[
            const Text(
              'Attractions',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: AppConstants.largeFont,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ..._attractionResults.map((attraction) => AttractionCard(
              attraction: attraction,
              onTap: () => _navigateToAttractionDetail(attraction.id),
              onFavorite: () {},
            )).toList(),
          ],
        ],
      ),
    );
  }

  Widget _buildCityResults() {
    if (_cityResults.isEmpty) {
      return _buildNoResults(message: 'No cities found');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _cityResults.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: CityCard(
            city: _cityResults[index],
            onTap: () => _navigateToCityAttractions(_cityResults[index].id),
          ),
        );
      },
    );
  }

  Widget _buildAttractionResults() {
    if (_attractionResults.isEmpty) {
      return _buildNoResults(message: 'No attractions found');
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _attractionResults.length,
      itemBuilder: (context, index) {
        return AttractionCard(
          attraction: _attractionResults[index],
          onTap: () => _navigateToAttractionDetail(_attractionResults[index].id),
          onFavorite: () {},
        );
      },
    );
  }

  Widget _buildNoResults({String? message}) {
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
            message ?? 'No results found',
            style: TextStyle(
              color: AppColors.textGrey.withOpacity(0.7),
              fontSize: AppConstants.largeFont,
              fontWeight: FontWeight.bold,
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
}
