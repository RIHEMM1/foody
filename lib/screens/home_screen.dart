import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/restaurant.dart';
import '../models/dish.dart';
import '../providers/cart_provider.dart';
import '../providers/user_provider.dart';
import '../providers/rating_provider.dart';
import 'menu_screen.dart';
import 'cart_screen.dart';
import 'signup_screen.dart';
import 'loyalty_screen.dart';
import 'rating_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Données exemple des restaurants avec plus de variété
  final List<Restaurant> _restaurants = const [
    Restaurant(
      id: '1',
      name: 'Pizza Italia',
      cuisine: 'Italienne',
      rating: 4.5,
      imageUrl: 'assets/pizza.jpg',
    ),
    Restaurant(
      id: '2',
      name: 'Burger House',
      cuisine: 'Américaine',
      rating: 4.2,
      imageUrl: 'assets/burger.jpg',
    ),
    Restaurant(
      id: '3',
      name: 'Sushi Zen',
      cuisine: 'Japonaise',
      rating: 4.7,
      imageUrl: 'assets/sushi.jpg',
    ),
    Restaurant(
      id: '4',
      name: 'Tacos Fever',
      cuisine: 'Mexicaine',
      rating: 4.0,
      imageUrl: 'assets/tacos.jpg',
    ),
    Restaurant(
      id: '5',
      name: 'Crêperie Bretonne',
      cuisine: 'Française',
      rating: 4.8,
      imageUrl: 'assets/crepes.jpg',
    ),
    Restaurant(
      id: '6',
      name: 'Délice Asiatique',
      cuisine: 'Asiatique',
      rating: 4.3,
      imageUrl: 'assets/asian.jpg',
    ),
  ];

  // Plats populaires pour la section "More Foods"
  final List<Dish> _popularDishes = const [
    Dish(
      id: '101',
      name: 'Pizza Margherita',
      description: 'Tomate, mozzarella, basilic frais',
      price: 12.50,
      imageUrl: 'assets/margherita.jpg',
      restaurantId: '1',
      categories: ['Pizza', 'Végétarien'],
      isVegetarian: true,
      preparationTime: 15,
    ),
    Dish(
      id: '102',
      name: 'Burger Deluxe',
      description: 'Steak angus, cheddar, bacon croustillant',
      price: 14.90,
      imageUrl: 'assets/burger_deluxe.jpg',
      restaurantId: '2',
      categories: ['Burger', 'Viande'],
      preparationTime: 10,
    ),
    Dish(
      id: '103',
      name: 'Sushi Mix',
      description: 'Assortiment de 12 pièces de sushi frais',
      price: 18.50,
      imageUrl: 'assets/sushi_mix.jpg',
      restaurantId: '3',
      categories: ['Sushi', 'Poisson'],
      preparationTime: 20,
    ),
    Dish(
      id: '104',
      name: 'Tacos Spécial',
      description: 'Viande marinée, frites, sauce maison',
      price: 9.50,
      imageUrl: 'assets/tacos_special.jpg',
      restaurantId: '4',
      categories: ['Tacos', 'Viande'],
      isSpicy: true,
      preparationTime: 8,
    ),
    Dish(
      id: '105',
      name: 'Crêpe Complète',
      description: 'Jambon, fromage, œuf, champignons',
      price: 7.50,
      imageUrl: 'assets/crepe_complete.jpg',
      restaurantId: '5',
      categories: ['Crêpe', 'Traditionnel'],
      preparationTime: 5,
    ),
    Dish(
      id: '106',
      name: 'Pad Thaï',
      description: 'Nouilles sautées aux crevettes et légumes',
      price: 13.50,
      imageUrl: 'assets/pad_thai.jpg',
      restaurantId: '6',
      categories: ['Asiatique', 'Crevettes'],
      isSpicy: true,
      preparationTime: 12,
    ),
    Dish(
      id: '107',
      name: 'Salade César',
      description: 'Laitue, poulet grillé, parmesan, croûtons',
      price: 10.50,
      imageUrl: 'assets/salade_cesar.jpg',
      restaurantId: '2',
      categories: ['Salade', 'Poulet'],
      preparationTime: 7,
    ),
    Dish(
      id: '108',
      name: 'Pizza Pepperoni',
      description: 'Sauce tomate, mozzarella, pepperoni',
      price: 14.00,
      imageUrl: 'assets/pizza_pepperoni.jpg',
      restaurantId: '1',
      categories: ['Pizza', 'Viande'],
      preparationTime: 15,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final ratingProvider = Provider.of<RatingProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Foody',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          // Points fidélité
          if (userProvider.isLoggedIn)
            IconButton(
              icon: Badge(
                label: Text('${userProvider.user?.loyaltyPoints ?? 0}'),
                child: const Icon(Icons.card_giftcard),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoyaltyScreen()),
                );
              },
            ),
          // Panier
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  if (!userProvider.isLoggedIn) {
                    // Rediriger vers l'inscription si pas connecté
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignupScreen()),
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CartScreen()),
                    );
                  }
                },
              ),
              if (cartProvider.totalItems > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 16,
                      minHeight: 16,
                    ),
                    child: Text(
                      '${cartProvider.totalItems}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),
          // Profil/Connexion
          IconButton(
            icon: Icon(userProvider.isLoggedIn ? Icons.person : Icons.login),
            onPressed: () {
              if (!userProvider.isLoggedIn) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignupScreen()),
                );
              }
              // Si connecté, pourrait ouvrir un menu profil
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section restaurants
            _buildSectionHeader('Restaurants près de chez vous'),
            _buildRestaurantsGrid(),
            
            // Section "More Foods" - Plats populaires
            _buildSectionHeader('Plats populaires'),
            _buildPopularDishes(context, ratingProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildRestaurantsGrid() {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _restaurants.length,
        itemBuilder: (context, index) {
          final restaurant = _restaurants[index];
          return _buildRestaurantCard(context, restaurant);
        },
      ),
    );
  }

  Widget _buildRestaurantCard(BuildContext context, Restaurant restaurant) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MenuScreen(restaurant: restaurant),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Image du restaurant
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: _getRestaurantColor(restaurant.id),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Icon(
                    _getRestaurantIcon(restaurant.id),
                    size: 40,
                    color: Colors.white,
                  ),
                ),
              ),
              // Informations
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        restaurant.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        restaurant.cuisine,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.amber[400],
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${restaurant.rating}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopularDishes(BuildContext context, RatingProvider ratingProvider) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: _popularDishes.length,
      itemBuilder: (context, index) {
        final dish = _popularDishes[index];
        final averageRating = ratingProvider.getAverageRating(dish.id);
        
        return _buildDishCard(context, dish, averageRating);
      },
    );
  }

  Widget _buildDishCard(BuildContext context, Dish dish, double averageRating) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          // Option: Voir les détails du plat ou évaluer
          _showDishOptions(context, dish);
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image du plat
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  color: _getDishColor(dish.id),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Icon(
                        Icons.fastfood,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    // Badges
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Row(
                        children: [
                          if (dish.isVegetarian)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                'VEG',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (dish.isSpicy)
                            Container(
                              margin: const EdgeInsets.only(left: 4),
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Text(
                                '🌶️',
                                style: TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Informations du plat
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dish.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      dish.description,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 10,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${dish.price}€',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                            fontSize: 14,
                          ),
                        ),
                        if (averageRating > 0)
                          Row(
                            children: [
                              Icon(
                                Icons.star,
                                color: Colors.amber[400],
                                size: 12,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                averageRating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDishOptions(BuildContext context, Dish dish) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.info, color: Colors.blue),
                title: const Text('Voir les détails'),
                onTap: () {
                  Navigator.pop(context);
                  _showDishDetails(context, dish);
                },
              ),
              ListTile(
                leading: const Icon(Icons.star, color: Colors.amber),
                title: const Text('Évaluer ce plat'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RatingScreen(dish: dish),
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.add_shopping_cart, color: Colors.green),
                title: const Text('Ajouter au panier'),
                onTap: () {
                  Navigator.pop(context);
                  final cartProvider = Provider.of<CartProvider>(context, listen: false);
                  cartProvider.addItem(dish);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${dish.name} ajouté au panier'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDishDetails(BuildContext context, Dish dish) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(dish.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dish.description),
            const SizedBox(height: 8),
            Text('Prix: ${dish.price}€'),
            Text('Préparation: ${dish.preparationTime} min'),
            if (dish.isVegetarian) const Text('🌱 Végétarien'),
            if (dish.isSpicy) const Text('🌶️ Épicé'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  // Méthodes utilitaires pour les couleurs et icônes
  Color _getRestaurantColor(String restaurantId) {
    final colors = [
      Colors.red[400]!,
      Colors.blue[400]!,
      Colors.green[400]!,
      Colors.orange[400]!,
      Colors.purple[400]!,
      Colors.teal[400]!,
    ];
    final index = int.parse(restaurantId) % colors.length;
    return colors[index];
  }

  IconData _getRestaurantIcon(String restaurantId) {
    switch (restaurantId) {
      case '1': return Icons.local_pizza;
      case '2': return Icons.lunch_dining;
      case '3': return Icons.set_meal;
      case '4': return Icons.restaurant;
      case '5': return Icons.breakfast_dining;
      case '6': return Icons.ramen_dining;
      default: return Icons.restaurant;
    }
  }

  Color _getDishColor(String dishId) {
    final colors = [
      Colors.red[300]!,
      Colors.blue[300]!,
      Colors.green[300]!,
      Colors.orange[300]!,
      Colors.purple[300]!,
      Colors.teal[300]!,
      Colors.pink[300]!,
      Colors.indigo[300]!,
    ];
    final index = int.parse(dishId.substring(dishId.length - 1)) % colors.length;
    return colors[index];
  }
}