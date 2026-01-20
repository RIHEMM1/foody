class User {
  final String id;
  final String email;
  final String name;
  final String phone;
  final DateTime createdAt;
  int loyaltyPoints;
  final List<String> addresses;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.createdAt,
    this.loyaltyPoints = 0,
    this.addresses = const [],
  });

  // Convertir en Map pour Firebase/Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'loyaltyPoints': loyaltyPoints,
      'addresses': addresses,
    };
  }

  // Créer depuis Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] ?? 0),
      loyaltyPoints: map['loyaltyPoints'] ?? 0,
      addresses: List<String>.from(map['addresses'] ?? []),
    );
  }
}