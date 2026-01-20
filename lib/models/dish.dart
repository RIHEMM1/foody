class Dish {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String restaurantId;
  final List<String> categories;
  final bool isVegetarian;
  final bool isSpicy;
  final int preparationTime; // en minutes

  const Dish({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.restaurantId,
    this.categories = const [],
    this.isVegetarian = false,
    this.isSpicy = false,
    this.preparationTime = 20,
  });
}