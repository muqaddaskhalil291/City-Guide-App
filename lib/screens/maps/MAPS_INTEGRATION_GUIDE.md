# 🗺️ Google Maps Integration - Complete Guide

## 📚 SAMAJHNE KE LIYE (Understanding Maps)

### 1. **Maps Integration Kya Hai?**

Maps integration matlab aapke app mein Google Maps add karna:
- 🗺️ Map dikhana (show map)
- 📍 Markers lagana (add pins/markers)
- 🧭 User ki location dikhana (show current location)
- 🚗 Directions dena (give directions)

---

## 🔧 KAISE KAAM KARTA HAI? (How It Works)

### Step-by-Step Process:

```
1. Google Cloud Console
   ↓
2. API Key Generate karo
   ↓
3. Flutter Project mein add karo
   ↓
4. Map Widget use karo
   ↓
5. Markers add karo
   ↓
6. Map Ready! ✅
```

---

## 📦 SETUP STEPS (Detailed)

### **Step 1: Google Cloud Console Setup**

```
1. Go to: https://console.cloud.google.com
2. Create Project → "City Guide App"
3. Enable APIs:
   - Maps SDK for Android
   - Maps SDK for iOS
   - Places API (optional)
   - Directions API (optional)
```

### **Step 2: API Key Generate**

```
1. Go to "Credentials" tab
2. Click "Create Credentials"
3. Select "API Key"
4. Copy your API key (example: AIzaSyD...)
5. Restrict key (optional but recommended):
   - Android: Add package name + SHA-1
   - iOS: Add bundle identifier
```

### **Step 3: Flutter Project Setup**

#### A. pubspec.yaml mein add karo:

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_maps_flutter: ^2.5.0  # Latest version
  geolocator: ^10.1.0          # Location access
  geocoding: ^2.1.1            # Address ↔ Coordinates
```

#### B. Platform-Specific Configuration:

**Android (android/app/src/main/AndroidManifest.xml):**

```xml
<manifest>
  <application>
    <!-- Add inside <application> tag -->
    <meta-data
      android:name="com.google.android.geo.API_KEY"
      android:value="YOUR_API_KEY_HERE"/>
  </application>
  
  <!-- Add permissions -->
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
  <uses-permission android:name="android.permission.INTERNET"/>
</manifest>
```

**iOS (ios/Runner/AppDelegate.swift):**

```swift
import UIKit
import Flutter
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("YOUR_API_KEY_HERE")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

**iOS (ios/Runner/Info.plist):**

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>We need your location to show nearby attractions</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>We need your location to show nearby attractions</string>
```

---

## 💻 CODE EXAMPLES

### **Example 1: Basic Map**

```dart
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late GoogleMapController _mapController;
  
  // Initial camera position (Karachi, Pakistan)
  static const LatLng _karachiCenter = LatLng(24.8607, 67.0011);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _karachiCenter,
          zoom: 12,  // Zoom level (1-20)
        ),
        onMapCreated: (controller) {
          _mapController = controller;
        },
        myLocationEnabled: true,  // Show user location
        myLocationButtonEnabled: true,  // Location button
      ),
    );
  }
}
```

### **Example 2: Map with Markers**

```dart
class MapWithMarkers extends StatefulWidget {
  @override
  State<MapWithMarkers> createState() => _MapWithMarkersState();
}

class _MapWithMarkersState extends State<MapWithMarkers> {
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _addMarkers();
  }

  void _addMarkers() {
    setState(() {
      // Add marker for Clifton Beach
      _markers.add(
        Marker(
          markerId: MarkerId('clifton_beach'),
          position: LatLng(24.8065, 67.0271),
          infoWindow: InfoWindow(
            title: 'Clifton Beach',
            snippet: 'Beautiful beach in Karachi',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueCyan,  // Cyan color marker
          ),
        ),
      );

      // Add marker for Mohatta Palace
      _markers.add(
        Marker(
          markerId: MarkerId('mohatta_palace'),
          position: LatLng(24.8119, 67.0334),
          infoWindow: InfoWindow(
            title: 'Mohatta Palace',
            snippet: 'Heritage museum',
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueOrange,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      initialCameraPosition: CameraPosition(
        target: LatLng(24.8607, 67.0011),
        zoom: 12,
      ),
      markers: _markers,  // Show markers
      onMarkerTapped: (markerId) {
        print('Marker tapped: $markerId');
      },
    );
  }
}
```

### **Example 3: Get User Location**

```dart
import 'package:geolocator/geolocator.dart';

class LocationHelper {
  // Check if location permission is granted
  static Future<bool> checkPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }

    return true;
  }

  // Get current location
  static Future<Position?> getCurrentLocation() async {
    bool hasPermission = await checkPermission();
    if (!hasPermission) return null;

    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}

// Usage:
Position? position = await LocationHelper.getCurrentLocation();
if (position != null) {
  print('Lat: ${position.latitude}, Lng: ${position.longitude}');
}
```

### **Example 4: Calculate Distance**

```dart
import 'package:geolocator/geolocator.dart';

// Calculate distance between two points
double calculateDistance(
  double lat1, double lng1,
  double lat2, double lng2,
) {
  return Geolocator.distanceBetween(
    lat1, lng1,
    lat2, lng2,
  ) / 1000; // Convert to kilometers
}

// Example:
double distance = calculateDistance(
  24.8607, 67.0011,  // Karachi
  24.8065, 67.0271,  // Clifton Beach
);
print('Distance: ${distance.toStringAsFixed(2)} km');
```

---

## 🎯 COMMON USE CASES

### 1. **Show Single Attraction on Map**
```dart
// Open map showing attraction location
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => MapViewPage(
      latitude: 24.8065,
      longitude: 67.0271,
      title: 'Clifton Beach',
    ),
  ),
);
```

### 2. **Show All City Attractions on Map**
```dart
// Show multiple attractions as markers
List<Marker> markers = attractions.map((attraction) {
  return Marker(
    markerId: MarkerId(attraction.id),
    position: LatLng(attraction.latitude, attraction.longitude),
    infoWindow: InfoWindow(title: attraction.name),
  );
}).toSet();
```

### 3. **Get Directions**
```dart
// Open Google Maps app with directions
String url = 'https://www.google.com/maps/dir/?api=1'
    '&origin=${userLat},${userLng}'
    '&destination=${destLat},${destLng}'
    '&travelmode=driving';

if (await canLaunch(url)) {
  await launch(url);
}
```

---

## 🔍 MAP PROPERTIES EXPLAINED

### Camera Position:
```dart
CameraPosition(
  target: LatLng(lat, lng),  // Center point
  zoom: 12,                  // Zoom level (1-20)
  tilt: 0,                   // Viewing angle (0-90)
  bearing: 0,                // Rotation (0-360)
)
```

### Map Types:
```dart
GoogleMap(
  mapType: MapType.normal,    // Normal (default)
  // mapType: MapType.satellite, // Satellite view
  // mapType: MapType.terrain,   // Terrain view
  // mapType: MapType.hybrid,    // Hybrid view
)
```

### Map Controls:
```dart
GoogleMap(
  myLocationEnabled: true,         // Show user location dot
  myLocationButtonEnabled: true,   // Location button
  zoomControlsEnabled: true,       // Zoom buttons (Android)
  compassEnabled: true,            // Compass
  mapToolbarEnabled: true,         // Map toolbar (Android)
  rotateGesturesEnabled: true,     // Rotation gestures
  scrollGesturesEnabled: true,     // Scroll gestures
  tiltGesturesEnabled: true,       // Tilt gestures
  zoomGesturesEnabled: true,       // Zoom gestures
)
```

---

## 💡 TIPS & BEST PRACTICES

### 1. **API Key Security**
```dart
// DON'T hardcode API key in code
// DO use environment variables or secure storage

// Good practice:
const String mapApiKey = String.fromEnvironment('MAPS_API_KEY');
```

### 2. **Loading State**
```dart
bool _isLoading = true;

@override
Widget build(BuildContext context) {
  return Stack(
    children: [
      GoogleMap(...),
      if (_isLoading)
        Center(child: CircularProgressIndicator()),
    ],
  );
}
```

### 3. **Error Handling**
```dart
try {
  Position position = await Geolocator.getCurrentPosition();
} catch (e) {
  print('Location error: $e');
  // Show error to user
}
```

### 4. **Custom Markers (Icons)**
```dart
// Load custom marker icon
BitmapDescriptor customIcon = await BitmapDescriptor.fromAssetImage(
  ImageConfiguration(size: Size(48, 48)),
  'assets/images/custom_marker.png',
);

Marker(
  markerId: MarkerId('custom'),
  position: LatLng(lat, lng),
  icon: customIcon,
)
```

---

## 📊 PERFORMANCE OPTIMIZATION

### 1. **Limit Markers**
```dart
// Don't add too many markers (max 100-200)
// Use clustering for large datasets
```

### 2. **Update Only When Needed**
```dart
// Don't rebuild entire map frequently
// Use setState() carefully
```

### 3. **Dispose Controller**
```dart
@override
void dispose() {
  _mapController.dispose();
  super.dispose();
}
```

---

## 🐛 COMMON ERRORS & SOLUTIONS

### Error 1: "Map not showing"
**Solution:** Check API key is correct and enabled

### Error 2: "Location permission denied"
**Solution:** Request permissions in code + add to manifest

### Error 3: "Markers not appearing"
**Solution:** Check coordinates are valid and zoom level is appropriate

### Error 4: "App crashes on map"
**Solution:** 
- Check API key in both AndroidManifest.xml and Info.plist
- Enable required APIs in Google Cloud Console
- Run `flutter clean` and rebuild

---

## 📱 COMPLETE FLOW IN YOUR APP

```
User opens Attraction Detail Page
    ↓
Taps "View on Map" button
    ↓
Map Screen opens
    ↓
Shows attraction location with marker
    ↓
User can:
  - Zoom in/out
  - See their location
  - Get directions
  - View nearby attractions
```

---

## 🎓 SUMMARY (Urdu)

**Maps Integration Mein Ye Steps Hote Hain:**

1. **Google Console** → API Key banao
2. **pubspec.yaml** → Package add karo
3. **Android/iOS** → API key config karo
4. **Code** → GoogleMap widget use karo
5. **Markers** → Locations add karo
6. **Location** → User ki location show karo
7. **Directions** → Google Maps app open karo

**Ye Sab Kuch Coordinates (Latitude, Longitude) pe based hai:**
- Latitude: North/South position (e.g., 24.8607)
- Longitude: East/West position (e.g., 67.0011)

**Common Features:**
- ✅ Map dikhana
- ✅ Markers lagana
- ✅ Current location
- ✅ Zoom in/out
- ✅ Directions
- ✅ Distance calculate

---

**Samajh aa gaya? Ab code dekho! 👇**
