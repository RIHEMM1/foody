import 'package:flutter/material.dart';
import '../models/user..dart';

class UserProvider with ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  void login(User user) {
    _user = user;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateUser(User updatedUser) {
    _user = updatedUser;
    notifyListeners();
  }

  void addLoyaltyPoints(int points) {
    if (_user != null) {
      _user!.loyaltyPoints += points;
      notifyListeners();
    }
  }

  void useLoyaltyPoints(int points) {
    if (_user != null && _user!.loyaltyPoints >= points) {
      _user!.loyaltyPoints -= points;
      notifyListeners();
    }
  }

  // Simulation de chargement utilisateur
  void loadUserData() {
    // En production, récupérer depuis Firebase/Firestore
    _user = User(
      id: 'user_123',
      email: 'client@example.com',
      name: 'Jean Dupont',
      phone: '+33 6 12 34 56 78',
      createdAt: DateTime.now(),
      loyaltyPoints: 150,
      addresses: [
        '12 Rue de la Paix, 75001 Paris',
        '45 Avenue des Champs-Élysées, 75008 Paris'
      ],
    );
    _isLoggedIn = true;
    notifyListeners();
  }
}