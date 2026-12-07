import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../data/dummy_data.dart';
import '../../models/attraction_model.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

class ManageAttractionsPage extends StatefulWidget {
  const ManageAttractionsPage({Key? key}) : super(key: key);

  @override
  State<ManageAttractionsPage> createState() => _ManageAttractionsPageState();
}

class _ManageAttractionsPageState extends State<ManageAttractionsPage> {
  List<Attraction> _attractions = [];
  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadAttractions();
  }

  void _loadAttractions() {
    setState(() {
      _attractions = DummyData.getAllAttractions();
    });
  }

  void _filterAttractions(String filter) {
    setState(() {
      _selectedFilter = filter;
      if (filter == 'All') {
        _attractions = DummyData.getAllAttractions();
      } else {
        _attractions = DummyData.getAllAttractions()
            .where((a) => a.category == filter)
            .toList();
      }
    });
  }

  void _addNewAttraction() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddEditAttractionPage(),
      ),
    ).then((_) => _loadAttractions());
  }

  void _editAttraction(Attraction attraction) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditAttractionPage(attraction: attraction),
      ),
    ).then((_) => _loadAttractions());
  }

  void _deleteAttraction(Attraction attraction) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.backgroundCard,
        title: const Text(
          'Delete Attraction',
          style: TextStyle(color: AppColors.textWhite),
        ),
        content: Text(
          'Are you sure you want to delete "${attraction.name}"?',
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
                _attractions.remove(attraction);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${attraction.name} deleted'),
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

            // Attractions List
            Expanded(
              child: _buildAttractionsList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewAttraction,
        backgroundColor: AppColors.primaryCyan,
        icon: const Icon(Icons.add),
        label: const Text('Add Attraction'),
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
                  'Manage Attractions',
                  style: TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.titleFont,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${_attractions.length} attractions',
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
    final filters = ['All', 'Restaurant', 'Museum', 'Beach', 'Historical Site', 'Park'];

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
            onTap: () => _filterAttractions(filter),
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

  Widget _buildAttractionsList() {
    if (_attractions.isEmpty) {
      return const Center(
        child: Text(
          'No attractions found',
          style: TextStyle(color: AppColors.textGrey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.mediumPadding),
      itemCount: _attractions.length,
      itemBuilder: (context, index) {
        final attraction = _attractions[index];
        return _buildAttractionItem(attraction);
      },
    );
  }

  Widget _buildAttractionItem(Attraction attraction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              attraction.imageUrl,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 80,
                height: 80,
                color: AppColors.backgroundDark,
                child: const Icon(Icons.image, color: AppColors.primaryCyan),
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attraction.name,
                  style: const TextStyle(
                    color: AppColors.textWhite,
                    fontSize: AppConstants.mediumFont,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
Text(
                  attraction.category,
                  style: TextStyle(
                    color: AppColors.textGrey.withOpacity(0.7),
                    fontSize: AppConstants.smallFont,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      attraction.rating.toString(),
                      style: const TextStyle(
                        color: AppColors.textWhite,
                        fontSize: AppConstants.smallFont,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '${attraction.reviewCount} reviews',
                      style: TextStyle(
                        color: AppColors.textGrey.withOpacity(0.7),
                        fontSize: AppConstants.smallFont,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Actions
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.primaryCyan),
            color: AppColors.backgroundCard,
            onSelected: (value) {
              if (value == 'edit') {
                _editAttraction(attraction);
              } else if (value == 'delete') {
                _deleteAttraction(attraction);
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit, color: AppColors.primaryCyan, size: 20),
                    SizedBox(width: 8),
                    Text('Edit', style: TextStyle(color: AppColors.textWhite)),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: AppColors.error, size: 20),
                    SizedBox(width: 8),
                    Text('Delete', style: TextStyle(color: AppColors.error)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Add/Edit Attraction Page
class AddEditAttractionPage extends StatefulWidget {
  final Attraction? attraction;

  const AddEditAttractionPage({Key? key, this.attraction}) : super(key: key);

  @override
  State<AddEditAttractionPage> createState() => _AddEditAttractionPageState();
}

class _AddEditAttractionPageState extends State<AddEditAttractionPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();
  final _hoursController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    if (widget.attraction != null) {
      _nameController.text = widget.attraction!.name;
      _categoryController.text = widget.attraction!.category;
      _descriptionController.text = widget.attraction!.description;
      _addressController.text = widget.attraction!.address;
      _phoneController.text = widget.attraction!.phone;
      _websiteController.text = widget.attraction!.website;
      _hoursController.text = widget.attraction!.openingHours;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _hoursController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.attraction == null
                  ? 'Attraction added successfully'
                  : 'Attraction updated successfully',
            ),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.attraction != null;

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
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
                  Text(
                    isEdit ? 'Edit Attraction' : 'Add Attraction',
                    style: const TextStyle(
                      color: AppColors.textWhite,
                      fontSize: AppConstants.titleFont,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // Form
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppConstants.mediumPadding),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
CustomTextField(
                        controller: _nameController,
                        hintText: 'Attraction Name',
                        icon: Icons.attractions,
                        maxLines: 1,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _categoryController,
                        hintText: 'Category',
                        icon: Icons.category,
                        maxLines: 1,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _descriptionController,
                        hintText: 'Description',
                        icon: Icons.description,
                        maxLines: 3,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _addressController,
                        hintText: 'Address',
                        icon: Icons.location_on,
                        maxLines: 1,
                        validator: (v) => v!.isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _phoneController,
                        hintText: 'Phone',
                        icon: Icons.phone,
                        maxLines: 1,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _websiteController,
                        hintText: 'Website',
                        icon: Icons.language,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: _hoursController,
                        hintText: 'Opening Hours',
                        icon: Icons.access_time,
                        maxLines: 1,
                      ),
                      const SizedBox(height: 30),
                      CustomButton(
                        text: isEdit ? 'Update Attraction' : 'Add Attraction',
                        onPressed: _save,
                        isLoading: _isLoading,
                        icon: Icons.save,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
