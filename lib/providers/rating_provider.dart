import 'package:flutter/material.dart';
import '../models/rating.dart';

class RatingProvider with ChangeNotifier {
  final List<Rating> _ratings = [];

  List<Rating> get ratings => _ratings;

  void addRating(Rating rating) {
    _ratings.add(rating);
    notifyListeners();
  }

  List<Rating> getRatingsForDish(String dishId) {
    return _ratings.where((rating) => rating.dishId == dishId).toList();
  }

  double getAverageRating(String dishId) {
    final dishRatings = getRatingsForDish(dishId);
    if (dishRatings.isEmpty) return 0.0;
    
    final total = dishRatings.fold(0.0, (sum, rating) => sum + rating.rating);
    return total / dishRatings.length;
  }

  int getRatingCount(String dishId) {
    return getRatingsForDish(dishId).length;
  }

  // Obtenir la distribution des notes
  Map<int, int> getRatingDistribution(String dishId) {
    final distribution = <int, int>{1: 0, 2: 0, 3: 0, 4: 0, 5: 0};
    final dishRatings = getRatingsForDish(dishId);
    
    for (final rating in dishRatings) {
      final roundedRating = rating.rating.round();
      distribution[roundedRating] = (distribution[roundedRating] ?? 0) + 1;
    }
    
    return distribution;
  }

  // Données exemple
  void loadSampleData() {
    _ratings.addAll([
      Rating(
        id: '1',
        dishId: '1',
        userId: 'user1',
        userName: 'Marie L.',
        rating: 4.5,
        comment: 'Délicieux ! La pâte est parfaite.',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Rating(
        id: '2',
        dishId: '1',
        userId: 'user2',
        userName: 'Pierre M.',
        rating: 5.0,
        comment: 'Meilleure pizza de Paris !',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
      ),
      Rating(
        id: '3',
        dishId: '2',
        userId: 'user3',
        userName: 'Sophie T.',
        rating: 4.0,
        comment: 'Très bon burger, viande de qualité.',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Rating(
        id: '4',
        dishId: '3',
        userId: 'user4',
        userName: 'Thomas R.',
        rating: 4.8,
        comment: 'Sushi très frais, excellent rapport qualité-prix.',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Rating(
        id: '5',
        dishId: '4',
        userId: 'user5',
        userName: 'Laura S.',
        rating: 3.5,
        comment: 'Bon mais un peu trop épicé à mon goût.',
        createdAt: DateTime.now().subtract(const Duration(days: 7)),
      ),
    ]);
  }
}