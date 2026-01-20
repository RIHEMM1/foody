import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/user_provider.dart';
import 'providers/loyalty_provider.dart';
import 'providers/rating_provider.dart'; // AJOUTER
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(create: (context) => LoyaltyProvider()),
        ChangeNotifierProvider(create: (context) => RatingProvider()..loadSampleData()), // AJOUTER
      ],
      child: MaterialApp(
        title: 'Foody',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          useMaterial3: true,
          fontFamily: 'Roboto',
        ),
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}