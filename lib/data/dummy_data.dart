import '../models/city_model.dart';
import '../models/attraction_model.dart';
import '../models/review_model.dart';

class DummyData {
  // Dummy Cities Data
  static final List<City> cities = [
    City(
      id: 'karachi',
      name: 'Karachi',
      country: 'Pakistan',
      description: 'The city of lights, Pakistan\'s largest metropolis and economic hub with beautiful beaches and vibrant culture.',
      imageUrl: 'https://images.unsplash.com/photo-1588181664227-e06c3d2d5e5f?w=800',
      rating: 4.5,
      attractionCount: 45,
      highlights: ['Clifton Beach', 'Port Grand', 'Mohatta Palace', 'Food Street'],
      isFeatured: true,
    ),
    City(
      id: 'lahore',
      name: 'Lahore',
      country: 'Pakistan',
      description: 'The heart of Pakistan, rich in history and culture with magnificent Mughal architecture and delicious food.',
      imageUrl: 'https://images.unsplash.com/photo-1584469795773-e27d8c6b2e6e?w=800',
      rating: 4.8,
      attractionCount: 52,
      highlights: ['Badshahi Mosque', 'Lahore Fort', 'Food Street', 'Shalimar Gardens'],
      isFeatured: true,
    ),
    City(
      id: 'islamabad',
      name: 'Islamabad',
      country: 'Pakistan',
      description: 'The beautiful capital city nestled in the Margalla Hills, known for its modern architecture and greenery.',
      imageUrl: 'https://images.unsplash.com/photo-1585128792339-ce6cffc44db3?w=800',
      rating: 4.7,
      attractionCount: 38,
      highlights: ['Faisal Mosque', 'Margalla Hills', 'Daman-e-Koh', 'Pakistan Monument'],
      isFeatured: true,
    ),
    City(
      id: 'multan',
      name: 'Multan',
      country: 'Pakistan',
      description: 'The city of saints, famous for its beautiful shrines, handicrafts, and traditional culture.',
      imageUrl: 'https://images.unsplash.com/photo-1587974928442-77dc3e0dba72?w=800',
      rating: 4.3,
      attractionCount: 28,
      highlights: ['Shrine of Bahauddin Zakariya', 'Multan Fort', 'Hussain Agahi Bazaar'],
      isFeatured: false,
    ),
    City(
      id: 'peshawar',
      name: 'Peshawar',
      country: 'Pakistan',
      description: 'Ancient city with rich history, gateway to the Khyber Pass and home to traditional bazaars.',
      imageUrl: 'https://images.unsplash.com/photo-1573829983885-36f8b2b8f7d8?w=800',
      rating: 4.4,
      attractionCount: 32,
      highlights: ['Qissa Khwani Bazaar', 'Peshawar Museum', 'Bala Hisar Fort'],
      isFeatured: false,
    ),
    City(
      id: 'hunza',
      name: 'Hunza Valley',
      country: 'Pakistan',
      description: 'Breathtaking mountain valley in Gilgit-Baltistan, paradise for nature lovers and adventure seekers.',
      imageUrl: 'https://images.unsplash.com/photo-1580837119756-563d608dd119?w=800',
      rating: 4.9,
      attractionCount: 25,
      highlights: ['Karimabad', 'Attabad Lake', 'Altit Fort', 'Eagle\'s Nest'],
      isFeatured: true,
    ),
  ];

  // Dummy Attractions Data (Karachi)
  static final List<Attraction> karachiAttractions = [
    Attraction(
      id: 'khi_001',
      cityId: 'karachi',
      name: 'Clifton Beach',
      category: 'Beach',
      description: 'One of Karachi\'s most popular beaches, perfect for evening walks and enjoying the sea breeze.',
      imageUrl: 'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
      rating: 4.2,
      reviewCount: 1250,
      address: 'Clifton, Karachi',
      phone: '+92-21-35830000',
      website: 'www.karachiguide.com/clifton',
      openingHours: 'Open 24 hours',
      latitude: 24.8065,
      longitude: 67.0271,
      tags: ['Beach', 'Family-Friendly', 'Sunset'],
    ),
    Attraction(
      id: 'khi_002',
      cityId: 'karachi',
      name: 'Mohatta Palace',
      category: 'Museum',
      description: 'A beautiful heritage building turned museum showcasing art and history of the region.',
      imageUrl: 'https://images.unsplash.com/photo-1566127444979-b3d2b654e3a6?w=800',
      rating: 4.6,
      reviewCount: 892,
      address: 'Hatim Alvi Road, Clifton, Karachi',
      phone: '+92-21-35835271',
      website: 'www.mohattapalace.org',
      openingHours: '10:00 AM - 6:00 PM (Closed Monday)',
      latitude: 24.8119,
      longitude: 67.0334,
      tags: ['Museum', 'History', 'Architecture'],
    ),
    Attraction(
      id: 'khi_003',
      cityId: 'karachi',
      name: 'Port Grand',
      category: 'Entertainment',
      description: 'A vibrant food and entertainment destination by the waterfront with restaurants and activities.',
      imageUrl: 'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?w=800',
      rating: 4.4,
      reviewCount: 2100,
      address: 'Native Jetty Bridge, Karachi',
      phone: '+92-21-111-PORT-44',
      website: 'www.portgrand.com.pk',
      openingHours: '5:00 PM - 12:00 AM',
      latitude: 24.8446,
      longitude: 66.9882,
      tags: ['Food', 'Entertainment', 'Waterfront'],
    ),
    Attraction(
      id: 'khi_004',
      cityId: 'karachi',
      name: 'Karachi Eat Food Festival',
      category: 'Event',
      description: 'Annual food festival featuring local and international cuisines from top restaurants.',
      imageUrl: 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800',
      rating: 4.7,
      reviewCount: 1580,
      address: 'Frere Hall, Karachi (Location may vary)',
      phone: '+92-300-1234567',
      website: 'www.karachieat.com',
      openingHours: 'January (Annual Event)',
      latitude: 24.8481,
      longitude: 67.0297,
      tags: ['Food', 'Festival', 'Entertainment'],
    ),
    Attraction(
      id: 'khi_005',
      cityId: 'karachi',
      name: 'Pakistan Maritime Museum',
      category: 'Museum',
      description: 'Naval museum showcasing maritime history with submarines, aircraft, and naval vessels on display.',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800',
      rating: 4.5,
      reviewCount: 756,
      address: 'Habib Ibrahim Rahimtoola Road, Karachi',
      phone: '+92-21-99203846',
      website: 'www.maritimemuseum.gov.pk',
      openingHours: '9:00 AM - 9:00 PM',
      latitude: 24.8295,
      longitude: 66.9771,
      tags: ['Museum', 'Navy', 'Educational'],
    ),
  ];

  // Dummy Attractions Data (Lahore)
  static final List<Attraction> lahoreAttractions = [
    Attraction(
      id: 'lhr_001',
      cityId: 'lahore',
      name: 'Badshahi Mosque',
      category: 'Religious Site',
      description: 'A magnificent Mughal-era mosque, one of the largest in the world with stunning architecture.',
      imageUrl: 'https://images.unsplash.com/photo-1580836432423-f0185ba68cce?w=800',
      rating: 4.9,
      reviewCount: 3200,
      address: 'Walled City, Lahore',
      phone: '+92-42-99213975',
      website: 'www.badshahimosque.pk',
      openingHours: '5:00 AM - 10:00 PM',
      latitude: 31.5881,
      longitude: 74.3097,
      tags: ['Religious', 'Architecture', 'Historical'],
    ),
    Attraction(
      id: 'lhr_002',
      cityId: 'lahore',
      name: 'Lahore Fort',
      category: 'Historical Site',
      description: 'UNESCO World Heritage Site, a citadel showcasing magnificent Mughal architecture.',
      imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=800',
      rating: 4.7,
      reviewCount: 2450,
      address: 'Fort Road, Walled City, Lahore',
      phone: '+92-42-99213518',
      website: 'www.lahorefort.pk',
      openingHours: '9:00 AM - 5:00 PM',
      latitude: 31.5880,
      longitude: 74.3154,
      tags: ['Historical', 'UNESCO', 'Architecture'],
    ),
    Attraction(
      id: 'lhr_003',
      cityId: 'lahore',
      name: 'Food Street (Gawalmandi)',
      category: 'Food Street',
      description: 'Famous street food destination offering authentic Lahori cuisine and traditional delicacies.',
      imageUrl: 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=800',
      rating: 4.6,
      reviewCount: 1890,
      address: 'Gawalmandi, Lahore',
      phone: 'N/A',
      website: 'www.lahore-foodstreet.com',
      openingHours: '6:00 PM - 2:00 AM',
      latitude: 31.5670,
      longitude: 74.3166,
      tags: ['Food', 'Street Food', 'Traditional'],
    ),
    Attraction(
      id: 'lhr_004',
      cityId: 'lahore',
      name: 'Shalimar Gardens',
      category: 'Park',
      description: 'UNESCO World Heritage Site, beautiful Mughal gardens with fountains and pavilions.',
      imageUrl: 'https://images.unsplash.com/photo-1585581143049-68b8f1285e9e?w=800',
      rating: 4.5,
      reviewCount: 1320,
      address: 'Grand Trunk Road, Lahore',
      phone: '+92-42-99203766',
      website: 'www.shalimargardens.pk',
      openingHours: '8:00 AM - 6:00 PM',
      latitude: 31.5869,
      longitude: 74.3911,
      tags: ['Gardens', 'UNESCO', 'Historical'],
    ),
  ];

  // Dummy Attractions Data (Islamabad)
  static final List<Attraction> islamabadAttractions = [
    Attraction(
      id: 'isb_001',
      cityId: 'islamabad',
      name: 'Faisal Mosque',
      category: 'Religious Site',
      description: 'Iconic mosque with modern architecture, one of the largest mosques in South Asia.',
      imageUrl: 'https://images.unsplash.com/photo-1583248369069-9d91f1640fe6?w=800',
      rating: 4.9,
      reviewCount: 4100,
      address: 'Shah Faisal Avenue, Islamabad',
      phone: '+92-51-9258001',
      website: 'www.faisalmosque.pk',
      openingHours: 'Open 24 hours',
      latitude: 33.7295,
      longitude: 73.0372,
      tags: ['Religious', 'Architecture', 'Iconic'],
    ),
    Attraction(
      id: 'isb_002',
      cityId: 'islamabad',
      name: 'Daman-e-Koh',
      category: 'Viewpoint',
      description: 'Scenic viewpoint in Margalla Hills offering panoramic views of Islamabad city.',
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=800',
      rating: 4.7,
      reviewCount: 2890,
      address: 'Margalla Hills, Islamabad',
      phone: 'N/A',
      website: 'www.islamabadguide.com/daman-e-koh',
      openingHours: '6:00 AM - 10:00 PM',
      latitude: 33.7370,
      longitude: 73.0590,
      tags: ['Nature', 'Viewpoint', 'Hiking'],
    ),
    Attraction(
      id: 'isb_003',
      cityId: 'islamabad',
      name: 'Pakistan Monument',
      category: 'Monument',
      description: 'National monument representing the four provinces and three territories of Pakistan.',
      imageUrl: 'https://images.unsplash.com/photo-1582407947304-fd86f028f716?w=800',
      rating: 4.6,
      reviewCount: 1670,
      address: 'Shakarparian, Islamabad',
      phone: '+92-51-9209134',
      website: 'www.pakistanmonument.gov.pk',
      openingHours: '9:00 AM - 6:00 PM (Closed Monday)',
      latitude: 33.6930,
      longitude: 73.0685,
      tags: ['Monument', 'Museum', 'National'],
    ),
  ];

  // Get all attractions
  static List<Attraction> getAllAttractions() {
    return [
      ...karachiAttractions,
      ...lahoreAttractions,
      ...islamabadAttractions,
    ];
  }

  // Get attractions by city ID
  static List<Attraction> getAttractionsByCity(String cityId) {
    switch (cityId) {
      case 'karachi':
        return karachiAttractions;
      case 'lahore':
        return lahoreAttractions;
      case 'islamabad':
        return islamabadAttractions;
      default:
        return [];
    }
  }

  // Get featured cities
  static List<City> getFeaturedCities() {
    return cities.where((city) => city.isFeatured).toList();
  }

  // Search attractions
  static List<Attraction> searchAttractions(String query) {
    final allAttractions = getAllAttractions();
    final lowercaseQuery = query.toLowerCase();
    
    return allAttractions.where((attraction) {
      return attraction.name.toLowerCase().contains(lowercaseQuery) ||
          attraction.description.toLowerCase().contains(lowercaseQuery) ||
          attraction.category.toLowerCase().contains(lowercaseQuery) ||
          attraction.tags.any((tag) => tag.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  // Dummy Reviews Data
  static final List<Review> reviews = [
    // Clifton Beach Reviews
    Review(
      id: 'rev_001',
      attractionId: 'khi_001',
      userId: 'user_001',
      userName: 'Ahmed Khan',
      userImage: 'https://i.pravatar.cc/150?img=12',
      rating: 4.5,
      comment: 'Beautiful beach! Great place for evening walks with family. The sunset view is amazing. Food stalls are reasonably priced.',
      date: DateTime.now().subtract(const Duration(days: 5)),
      likes: 24,
    ),
    Review(
      id: 'rev_002',
      attractionId: 'khi_001',
      userId: 'user_002',
      userName: 'Fatima Ali',
      userImage: 'https://i.pravatar.cc/150?img=5',
      rating: 3.5,
      comment: 'Nice beach but can get crowded on weekends. Parking is a bit challenging. Overall good experience.',
      date: DateTime.now().subtract(const Duration(days: 12)),
      likes: 15,
    ),
    Review(
      id: 'rev_003',
      attractionId: 'khi_001',
      userId: 'user_003',
      userName: 'Hassan Raza',
      userImage: 'https://i.pravatar.cc/150?img=33',
      rating: 5.0,
      comment: 'Love this place! Perfect for photography and relaxation. The camel rides are fun for kids.',
      date: DateTime.now().subtract(const Duration(days: 20)),
      likes: 42,
    ),

    // Mohatta Palace Reviews
    Review(
      id: 'rev_004',
      attractionId: 'khi_002',
      userId: 'user_004',
      userName: 'Sarah Ahmed',
      userImage: 'https://i.pravatar.cc/150?img=9',
      rating: 5.0,
      comment: 'Absolutely stunning architecture! The museum has excellent art collections. A must-visit for history lovers.',
      date: DateTime.now().subtract(const Duration(days: 8)),
      likes: 38,
    ),
    Review(
      id: 'rev_005',
      attractionId: 'khi_002',
      userId: 'user_005',
      userName: 'Bilal Sheikh',
      userImage: 'https://i.pravatar.cc/150?img=15',
      rating: 4.5,
      comment: 'Beautiful heritage building. Well maintained. The staff is knowledgeable and helpful.',
      date: DateTime.now().subtract(const Duration(days: 15)),
      likes: 21,
    ),

    // Port Grand Reviews
    Review(
      id: 'rev_006',
      attractionId: 'khi_003',
      userId: 'user_006',
      userName: 'Zainab Malik',
      userImage: 'https://i.pravatar.cc/150?img=20',
      rating: 4.0,
      comment: 'Great food options and lovely atmosphere. Perfect for dinner with family. Live music on weekends!',
      date: DateTime.now().subtract(const Duration(days: 3)),
      likes: 31,
    ),

    // Badshahi Mosque Reviews
    Review(
      id: 'rev_007',
      attractionId: 'lhr_001',
      userId: 'user_007',
      userName: 'Usman Tariq',
      userImage: 'https://i.pravatar.cc/150?img=11',
      rating: 5.0,
      comment: 'Magnificent! The grandeur is breathtaking. A masterpiece of Mughal architecture. Very peaceful and spiritual.',
      date: DateTime.now().subtract(const Duration(days: 7)),
      likes: 67,
    ),
    Review(
      id: 'rev_008',
      attractionId: 'lhr_001',
      userId: 'user_008',
      userName: 'Ayesha Butt',
      userImage: 'https://i.pravatar.cc/150?img=25',
      rating: 4.8,
      comment: 'Stunning mosque! The marble work is exquisite. Best to visit early morning to avoid crowds.',
      date: DateTime.now().subtract(const Duration(days: 14)),
      likes: 53,
    ),

    // Lahore Fort Reviews
    Review(
      id: 'rev_009',
      attractionId: 'lhr_002',
      userId: 'user_009',
      userName: 'Ali Hassan',
      userImage: 'https://i.pravatar.cc/150?img=8',
      rating: 4.7,
      comment: 'Rich in history and culture. The Sheesh Mahal is absolutely stunning. Take a guide for better experience.',
      date: DateTime.now().subtract(const Duration(days: 10)),
      likes: 44,
    ),

    // Faisal Mosque Reviews
    Review(
      id: 'rev_010',
      attractionId: 'isb_001',
      userId: 'user_010',
      userName: 'Mariam Khan',
      userImage: 'https://i.pravatar.cc/150?img=23',
      rating: 5.0,
      comment: 'Iconic and beautiful! The architecture is modern yet spiritual. The view with Margalla Hills in background is spectacular.',
      date: DateTime.now().subtract(const Duration(days: 4)),
      likes: 89,
    ),
    Review(
      id: 'rev_011',
      attractionId: 'isb_001',
      userId: 'user_011',
      userName: 'Hamza Ali',
      userImage: 'https://i.pravatar.cc/150?img=17',
      rating: 4.9,
      comment: 'Amazing place! Very clean and peaceful. Perfect for photography. The courtyard is huge and beautifully maintained.',
      date: DateTime.now().subtract(const Duration(days: 18)),
      likes: 72,
    ),

    // Daman-e-Koh Reviews
    Review(
      id: 'rev_012',
      attractionId: 'isb_002',
      userId: 'user_012',
      userName: 'Nida Abbasi',
      userImage: 'https://i.pravatar.cc/150?img=28',
      rating: 4.6,
      comment: 'Breathtaking views of Islamabad! Great hiking spot. The restaurant has decent food. Go during sunset!',
      date: DateTime.now().subtract(const Duration(days: 6)),
      likes: 36,
    ),
  ];

  // Get reviews by attraction ID
  static List<Review> getReviewsByAttraction(String attractionId) {
    return reviews.where((review) => review.attractionId == attractionId).toList();
  }

  // Get average rating for an attraction
  static double getAverageRating(String attractionId) {
    final attractionReviews = getReviewsByAttraction(attractionId);
    if (attractionReviews.isEmpty) return 0.0;
    
    final totalRating = attractionReviews.fold<double>(
      0.0,
      (sum, review) => sum + review.rating,
    );
    
    return totalRating / attractionReviews.length;
  }

  // Get review count for an attraction
  static int getReviewCount(String attractionId) {
    return getReviewsByAttraction(attractionId).length;
  }
}
