import 'package:flutter/material.dart';
import 'home_page.dart';
import 'menu_page.dart';
import 'offer_page.dart';
import 'profile_page.dart';
import 'cart_page.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {
  int _currentIndex = 0;
  String _selectedCategory = 'Hot';

  final List<Map<String, String>> cart = [];

  void _addToCart(Map<String, String> item) {
    setState(() => cart.add(item));
  }

  void _goToMenu(String category) {
    setState(() {
      _selectedCategory = category;
      _currentIndex = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        cartCount: cart.length,
        onAdd: _addToCart,
        onCategoryTap: _goToMenu,
      ),
      MenuPage(
        category: _selectedCategory,
        onAdd: _addToCart,
      ),
      const OfferPage(),
      const ProfilePage(),
      CartPage(cartItems: cart),
    ];

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.brown,
        onTap: (i) => setState(() => _currentIndex = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.restaurant_menu), label: 'Menu'),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_offer), label: 'Offers'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart), label: 'Cart'),
        ],
      ),
    );
  }
}
