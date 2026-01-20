import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/restaurant.dart';
import '../models/dish.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class MenuScreen extends StatelessWidget {
  final Restaurant restaurant;

  const MenuScreen({super.key, required this.restaurant});

  // Données exemple des plats
  final List<Dish> _dishes = const [
    Dish(
      id: '1',
      name: 'Pizza Margherita',
      description: 'Tomate, mozzarella, basilic frais',
      price: 12.50,
      imageUrl: 'assets/margherita.jpg',
      restaurantId: '1',
    ),
    Dish(
      id: '2',
      name: 'Pizza Pepperoni',
      description: 'Tomate, mozzarella, pepperoni',
      price: 14.50,
      imageUrl: 'assets/pepperoni.jpg',
      restaurantId: '1',
    ),
    Dish(
      id: '3',
      name: 'Burger Classique',
      description: 'Steak, salade, tomate, oignon',
      price: 9.90,
      imageUrl: 'assets/classic_burger.jpg',
      restaurantId: '2',
    ),
    Dish(
      id: '4',
      name: 'Burger Bacon',
      description: 'Steak, bacon, cheddar, sauce maison',
      price: 11.90,
      imageUrl: 'assets/bacon_burger.jpg',
      restaurantId: '2',
    ),
    Dish(
      id: '5',
      name: 'Sushi Mix',
      description: 'Assortiment de 12 pièces de sushi',
      price: 18.50,
      imageUrl: 'assets/sushi_mix.jpg',
      restaurantId: '3',
    ),
    Dish(
      id: '6',
      name: 'Tacos Classique',
      description: 'Viande, frites, sauce fromagère',
      price: 8.50,
      imageUrl: 'assets/tacos_classic.jpg',
      restaurantId: '4',
    ),
  ];

  List<Dish> get _restaurantDishes {
    return _dishes.where((dish) => dish.restaurantId == restaurant.id).toList();
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final dishes = _restaurantDishes;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          restaurant.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartScreen()),
                  );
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
        ],
      ),
      body: dishes.isEmpty
          ? const Center(
              child: Text(
                'Aucun plat disponible',
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: dishes.length,
              itemBuilder: (context, index) {
                final dish = dishes[index];
                return _buildDishCard(context, dish, cartProvider);
              },
            ),
    );
  }

  Widget _buildDishCard(BuildContext context, Dish dish, CartProvider cartProvider) {
    final isInCart = cartProvider.isInCart(dish.id);
    final quantity = cartProvider.getItemQuantity(dish.id);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du plat
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.fastfood,
                size: 40,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(width: 12),
            // Informations du plat
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dish.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dish.description,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${dish.price}€',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ),
            // Bouton d'ajout au panier
            Column(
              children: [
                if (isInCart)
                  Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.remove, size: 20),
                            onPressed: () => cartProvider.removeItem(dish.id),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.grey[200],
                              padding: const EdgeInsets.all(4),
                            ),
                          ),
                          Text(
                            '$quantity',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.add, size: 20),
                            onPressed: () => cartProvider.addItem(dish),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.grey[200],
                              padding: const EdgeInsets.all(4),
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () => cartProvider.removeItemCompletely(dish.id),
                        child: const Text(
                          'Retirer',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  ElevatedButton.icon(
                    onPressed: () => cartProvider.addItem(dish),
                    icon: const Icon(Icons.add_shopping_cart, size: 16),
                    label: const Text('Ajouter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}