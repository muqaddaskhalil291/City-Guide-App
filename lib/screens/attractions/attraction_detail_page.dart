import 'package:flutter/material.dart';
import '../../widgets/review_card.dart';
import '../../utils/colors.dart';
import '../../data/dummy_data.dart';
import '../../models/attraction_model.dart';
import '../../models/review_model.dart';
import '../../app_routes.dart';
import '../maps/map_view_page.dart';

class AttractionDetailPage extends StatefulWidget {
  final String attractionId;

  const AttractionDetailPage({
    Key? key,
    required this.attractionId,
  }) : super(key: key);

  @override
  State<AttractionDetailPage> createState() => _AttractionDetailPageState();
}

class _AttractionDetailPageState extends State<AttractionDetailPage> {
  Attraction? _attraction;
  List<Review> _reviews = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    final allAttractions = DummyData.getAllAttractions();
    _attraction = allAttractions.firstWhere(
      (a) => a.id == widget.attractionId,
      orElse: () => allAttractions.first,
    );
    _reviews = DummyData.getReviewsByAttraction(widget.attractionId);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (_attraction == null) {
      return const Scaffold(
        backgroundColor: AppColors.primaryDark,
        body: Center(
            child: CircularProgressIndicator(color: AppColors.primaryCyan)),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.primaryDark,
      body: Stack(
        children: [
          // 1. Scrollable Content
          Positioned.fill(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildImageHeader(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _buildTitleSection(),
                      const SizedBox(height: 24),
                      _buildAboutSection(),
                      const SizedBox(height: 24),
                      _buildContactInfoCard(),
                      const SizedBox(height: 24),
                      _buildTagsSection(),
                      const SizedBox(height: 24),
                      _buildReviewsSection(),
                      const SizedBox(height: 140),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const CircleAvatar(
                backgroundColor: Colors.black45,
                child: Icon(Icons.arrow_back, color: Colors.white),
              ),
            ),
          ),

          // 3. Fixed Bottom Buttons
          _buildBottomActionButtons(),
        ],
      ),
    );
  }

  Widget _buildImageHeader() {
    return SizedBox(
      height: 320,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            _attraction!.imageUrl,
            fit: BoxFit.cover,
            errorBuilder: (ctx, _, __) => Container(color: Colors.black26),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColors.primaryDark.withOpacity(0.9)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _attraction!.name,
          style: const TextStyle(
              color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 20),
            const SizedBox(width: 4),
            Text(
              "${_attraction!.rating} (${_reviews.length} reviews)",
              style: const TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("About",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(
          _attraction!.description,
          style:
              const TextStyle(color: Colors.white70, fontSize: 14, height: 1.5),
        ),
      ],
    );
  }

  Widget _buildContactInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _contactRow(Icons.access_time, "Hours", _attraction!.openingHours),
          const Divider(color: Colors.white10, height: 20),
          _contactRow(Icons.phone, "Phone", _attraction!.phone),
          const Divider(color: Colors.white10, height: 20),
          _contactRow(Icons.language, "Website", _attraction!.website),
        ],
      ),
    );
  }

  Widget _contactRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryCyan, size: 18),
        const SizedBox(width: 12),
        Expanded(
            child: Text(value,
                style: const TextStyle(color: Colors.white, fontSize: 13))),
      ],
    );
  }

  Widget _buildTagsSection() {
    return Wrap(
      spacing: 8,
      children: _attraction!.tags
          .map((tag) => Chip(
                label: Text(tag,
                    style: const TextStyle(
                        color: AppColors.primaryCyan, fontSize: 11)),
                backgroundColor: AppColors.primaryCyan.withOpacity(0.1),
              ))
          .toList(),
    );
  }

  Widget _buildReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Reviews",
            style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ..._reviews.map((r) => ReviewCard(review: r, onLike: () {})).toList(),
      ],
    );
  }

  Widget _buildBottomActionButtons() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 30),
        color: AppColors.primaryDark.withOpacity(0.95),
        child: Row(
          children: [
            // FIXED MAP BUTTON
            _internalButton(Icons.map, "Map", () {
              if (_attraction != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MapViewPage(attraction: _attraction!),
                  ),
                );
              }
            }),
            const SizedBox(width: 12),
            // REVIEW BUTTON
            _internalButton(Icons.rate_review, "Review", () {
              Navigator.pushNamed(context, AppRoutes.addReview,
                  arguments: widget.attractionId);
            }),
          ],
        ),
      ),
    );
  }

  Widget _internalButton(IconData icon, String label, VoidCallback onTap) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primaryCyan,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, color: Colors.black, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
