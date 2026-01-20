import 'package:flutter/material.dart';
import '../models/loyalty_history.dart';

class LoyaltyProvider with ChangeNotifier {
  final List<LoyaltyHistory> _history = [];

  List<LoyaltyHistory> get history => _history;

  void addPoints(String userId, int points, String description, String? orderId) {
    final newEntry = LoyaltyHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      points: points,
      description: description,
      date: DateTime.now(),
      isEarned: true,
      orderId: orderId,
    );
    
    _history.insert(0, newEntry);
    notifyListeners();
  }

  void usePoints(String userId, int points, String description) {
    final newEntry = LoyaltyHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: userId,
      points: points,
      description: description,
      date: DateTime.now(),
      isEarned: false,
    );
    
    _history.insert(0, newEntry);
    notifyListeners();
  }

  // Charger l'historique (simulation)
  void loadHistory(String userId) {
    _history.clear();
    
    // Données exemple
    _history.addAll([
      LoyaltyHistory(
        id: '1',
        userId: userId,
        points: 50,
        description: 'Commande #ORD001',
        date: DateTime.now().subtract(const Duration(days: 2)),
        isEarned: true,
        orderId: 'ORD001',
      ),
      LoyaltyHistory(
        id: '2',
        userId: userId,
        points: 100,
        description: 'Commande #ORD002',
        date: DateTime.now().subtract(const Duration(days: 5)),
        isEarned: true,
        orderId: 'ORD002',
      ),
      LoyaltyHistory(
        id: '3',
        userId: userId,
        points: 30,
        description: 'Achat avec points',
        date: DateTime.now().subtract(const Duration(days: 10)),
        isEarned: false,
      ),
    ]);
    
    notifyListeners();
  }

  int getTotalEarnedPoints() {
    return _history
        .where((entry) => entry.isEarned)
        .fold(0, (sum, entry) => sum + entry.points);
  }

  int getTotalUsedPoints() {
    return _history
        .where((entry) => !entry.isEarned)
        .fold(0, (sum, entry) => sum + entry.points);
  }
}