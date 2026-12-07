import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/city_model.dart';
import '../models/attraction_model.dart';
import '../models/review_model.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // --- CITIES ---
  
  Stream<List<City>> getCities() {
    return _db.collection('cities').snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => City.fromJson({...doc.data(), 'id': doc.id})).toList());
  }

  // --- ATTRACTIONS ---

  Stream<List<Attraction>> getAttractions(String cityId) {
    return _db
        .collection('attractions')
        .where('cityId', isEqualTo: cityId)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Attraction.fromJson({...doc.data(), 'id': doc.id}))
            .toList());
  }

  Future<Attraction> getAttraction(String attractionId) async {
    DocumentSnapshot doc = await _db.collection('attractions').doc(attractionId).get();
    return Attraction.fromJson({...doc.data() as Map<String, dynamic>, 'id': doc.id});
  }

  Future<void> addAttraction(Attraction attraction) {
    return _db.collection('attractions').add(attraction.toJson());
  }

  Future<void> updateAttraction(Attraction attraction) {
    return _db.collection('attractions').doc(attraction.id).update(attraction.toJson());
  }

  Future<void> deleteAttraction(String attractionId) {
    return _db.collection('attractions').doc(attractionId).delete();
  }

  // --- REVIEWS ---

  Stream<List<Review>> getReviews(String attractionId) {
    return _db
        .collection('reviews')
        .where('attractionId', isEqualTo: attractionId)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Review.fromJson({...doc.data(), 'id': doc.id}))
            .toList());
  }

  Future<void> addReview(Review review) {
    return _db.collection('reviews').add(review.toJson());
  }

  Future<void> deleteReview(String reviewId) {
    return _db.collection('reviews').doc(reviewId).delete();
  }

  // --- FAVORITES ---

  Future<void> addFavorite(String userId, String attractionId) {
    return _db.collection('users').doc(userId).update({
      'favoriteAttractions': FieldValue.arrayUnion([attractionId])
    });
  }

  Future<void> removeFavorite(String userId, String attractionId) {
    return _db.collection('users').doc(userId).update({
      'favoriteAttractions': FieldValue.arrayRemove([attractionId])
    });
  }

  Future<List<Attraction>> getUserFavorites(List<String> favoriteIds) async {
    if (favoriteIds.isEmpty) return [];
    
    // Firestore limited to 10 IDs in 'whereIn'
    // For simplicity, we fetch all and filter or do multiple queries
    // Here we'll just fetch each one or use whereIn if < 10
    if (favoriteIds.length <= 10) {
       var snapshot = await _db.collection('attractions')
          .where(FieldPath.documentId, whereIn: favoriteIds)
          .get();
       return snapshot.docs.map((doc) => Attraction.fromJson({...doc.data(), 'id': doc.id})).toList();
    } else {
      // Fetch individually for > 10
      List<Attraction> favorites = [];
      for (String id in favoriteIds) {
        DocumentSnapshot doc = await _db.collection('attractions').doc(id).get();
        if (doc.exists) {
          favorites.add(Attraction.fromJson({...doc.data() as Map<String, dynamic>, 'id': doc.id}));
        }
      }
      return favorites;
    }
  }
}
