import 'package:flutter/material.dart';
import '../../utils/colors.dart';
import '../../utils/constants.dart';
import '../../models/attraction_model.dart';

// NOTE: To use this, you need to:
// 1. Add to pubspec.yaml:
//    google_maps_flutter: ^2.5.0
//    geolocator: ^10.1.0
//
// 2. Get Google Maps API Key from:
//    https://console.cloud.google.com
//
// 3. Add API key to:
//    - Android: android/app/src/main/AndroidManifest.xml
//    - iOS: ios/Runner/AppDelegate.swift

class MapViewPage extends StatefulWidget {
  final Attraction? attraction;
  final List<Attraction>? attractions; // For showing multiple

  const MapViewPage({
    Key? key,
    this.attraction,
    this.attractions,
  }) : super(key: key);

  @override
  State<MapViewPage> createState() => _MapViewPageState();
}

class _MapViewPageState extends State<MapViewPage> {
  // GoogleMapController? _mapController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  void _initializeMap() async {
    // Simulate loading
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isLoading = false;
    });
  }

  // When Google Maps is integrated, use this:
  /*
  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
    setState(() {
      _isLoading = false;
    });
  }

  Set<Marker> _createMarkers() {
    Set<Marker> markers = {};
    
    if (widget.attraction != null) {
      // Single attraction
      markers.add(
        Marker(
          markerId: MarkerId(widget.attraction!.id),
          position: LatLng(
            widget.attraction!.latitude,
            widget.attraction!.longitude,
          ),
          infoWindow: InfoWindow(
            title: widget.attraction!.name,
            snippet: widget.attraction!.category,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueCyan,
          ),
        ),
      );
    } else if (widget.attractions != null) {
      // Multiple attractions
      for (var attraction in widget.attractions!) {
        markers.add(
          Marker(
            markerId: MarkerId(attraction.id),
            position: LatLng(
              attraction.latitude,
              attraction.longitude,
            ),
            infoWindow: InfoWindow(
              title: attraction.name,
              snippet: attraction.category,
            ),
          ),
        );
      }
    }
    
    return markers;
  }
  */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Map View (Placeholder - Google Maps will replace this)
              _buildMapPlaceholder(),

              // Header
              _buildHeader(),

              // Location Info Card (Bottom)
              if (widget.attraction != null) _buildLocationInfoCard(),

              // Loading Overlay
              if (_isLoading)
                Container(
                  color: Colors.black54,
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryCyan,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: 16,
      left: 16,
      right: 16,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard.withOpacity(0.9),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.primaryCyan,
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          // Map Type Button
          Container(
            decoration: BoxDecoration(
              color: AppColors.backgroundCard.withOpacity(0.9),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                Icons.layers,
                color: AppColors.primaryCyan,
              ),
              onPressed: () {
                // Toggle map type (normal/satellite)
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    // This is a placeholder. When you integrate Google Maps, replace with:
    /*
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(
          widget.attraction?.latitude ?? 24.8607,
          widget.attraction?.longitude ?? 67.0011,
        ),
        zoom: widget.attractions != null ? 12 : 15,
      ),
      markers: _createMarkers(),
      onMapCreated: _onMapCreated,
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      mapType: MapType.normal,
    );
    */

    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.map_outlined,
              size: 80,
              color: AppColors.primaryCyan.withOpacity(0.5),
            ),
            const SizedBox(height: 20),
            const Text(
              'Google Maps Integration',
              style: TextStyle(
                color: AppColors.textWhite,
                fontSize: AppConstants.extraLargeFont,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'To enable maps:\n\n'
              '1. Add google_maps_flutter to pubspec.yaml\n'
              '2. Get API key from Google Cloud Console\n'
              '3. Configure Android & iOS\n'
              '4. Uncomment code in map_view_page.dart',
              style: TextStyle(
                color: AppColors.textLight.withOpacity(0.8),
                fontSize: AppConstants.smallFont,
                height: 1.8,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            if (widget.attraction != null)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primaryCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primaryCyan.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.location_on,
                          color: AppColors.primaryCyan,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.attraction!.name,
                          style: const TextStyle(
                            color: AppColors.textWhite,
                            fontSize: AppConstants.mediumFont,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Lat: ${widget.attraction!.latitude.toStringAsFixed(4)}, '
                      'Lng: ${widget.attraction!.longitude.toStringAsFixed(4)}',
                      style: TextStyle(
                        color: AppColors.textLight.withOpacity(0.7),
                        fontSize: AppConstants.smallFont,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationInfoCard() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryCyan.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.attraction!.name,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: AppConstants.largeFont,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on,
                  color: AppColors.primaryCyan,
                  size: 16,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    widget.attraction!.address,
                    style: TextStyle(
                      color: AppColors.textLight.withOpacity(0.8),
                      fontSize: AppConstants.smallFont,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.directions,
                    label: 'Directions',
                    onTap: _openDirections,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildActionButton(
                    icon: Icons.phone,
                    label: 'Call',
                    onTap: _makeCall,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          gradient: AppColors.buttonGradient,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryCyan.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.textWhite, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: AppConstants.mediumFont,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDirections() {
    // When Google Maps is integrated:
    /*
    final String url = 'https://www.google.com/maps/dir/?api=1'
        '&destination=${widget.attraction!.latitude},${widget.attraction!.longitude}';
    launchUrl(Uri.parse(url));
    */

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Google Maps integration required'),
        backgroundColor: AppColors.backgroundCard,
      ),
    );
  }

  void _makeCall() {
    // When phone integration is added:
    /*
    final String url = 'tel:${widget.attraction!.phone}';
    launchUrl(Uri.parse(url));
    */

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Call: ${widget.attraction!.phone}'),
        backgroundColor: AppColors.backgroundCard,
      ),
    );
  }
}
