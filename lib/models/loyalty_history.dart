class LoyaltyHistory {
  final String id;
  final String userId;
  final int points;
  final String description;
  final DateTime date;
  final bool isEarned; // true=gagné, false=utilisé
  final String? orderId;

  LoyaltyHistory({
    required this.id,
    required this.userId,
    required this.points,
    required this.description,
    required this.date,
    required this.isEarned,
    this.orderId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'points': points,
      'description': description,
      'date': date.millisecondsSinceEpoch,
      'isEarned': isEarned,
      'orderId': orderId,
    };
  }

  factory LoyaltyHistory.fromMap(Map<String, dynamic> map) {
    return LoyaltyHistory(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      points: map['points'] ?? 0,
      description: map['description'] ?? '',
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] ?? 0),
      isEarned: map['isEarned'] ?? true,
      orderId: map['orderId'],
    );
  }
}