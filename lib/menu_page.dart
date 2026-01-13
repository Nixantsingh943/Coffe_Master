import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  final String category;
  final Function(Map<String, String>) onAdd;

  const MenuPage({super.key, required this.category, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> items = [
      {
        'name': 'Cappuccino',
        'price': '150',
        'type': 'Hot',
        'image': 'assets/images/cappuccino.png',
      },
      {
        'name': 'Latte',
        'price': '180',
        'type': 'Hot',
        'image': 'assets/images/latte.png',
      },
      {
        'name': 'Espresso',
        'price': '120',
        'type': 'Hot',
        'image': 'assets/images/espresso.png',
      },
      {
        'name': 'Black Coffee',
        'price': '130',
        'type': 'Hot',
        'image': 'assets/images/Black-Coffee.png',
      },
      {
        'name': 'Cold Coffee',
        'price': '170',
        'type': 'Cold',
        'image': 'assets/images/coldcoffee.png',
      },
      {
        'name': 'Vanilla Iced Coffee',
        'price': '200',
        'type': 'Cold',
        'image': 'assets/images/vanilla_icedcoffee.png',
      },
      {
        'name': 'Burger',
        'price': '150',
        'type': 'Snacks',
        'image': 'assets/images/burger.png',
      },
      {
        'name': 'French Fries',
        'price': '120',
        'type': 'Snacks',
        'image': 'assets/images/fries.png',
      },
      {
        'name': 'Pizza ',
        'price': '300',
        'type': 'Snacks',
        'image': 'assets/images/pizza.png',
      },
    ];

    final filteredItems = category == 'All'
        ? items
        : items.where((item) => item['type'] == category).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Menu - $category'),
        backgroundColor: Colors.brown,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: filteredItems.length,
        itemBuilder: (context, index) {
          final item = filteredItems[index];
          return _MenuCard(item: item, onAdd: () => onAdd(item));
        },
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final Map<String, String> item;
  final VoidCallback onAdd;

  const _MenuCard({required this.item, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                item['image']!,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹${item['price']}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.brown,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Add',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
