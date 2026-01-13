import 'package:flutter/material.dart';
import 'offer_page.dart';

class HomePage extends StatefulWidget {
  final int cartCount;
  final Function(Map<String, String>) onAdd;
  final Function(String category) onCategoryTap;

  const HomePage({
    super.key,
    required this.cartCount,
    required this.onAdd,
    required this.onCategoryTap,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fade;

  String selectedCategory = 'Hot';

  final categories = [
    {'label': 'Hot', 'icon': Icons.local_cafe},
    {'label': 'Cold', 'icon': Icons.icecream},
    {'label': 'Snacks', 'icon': Icons.fastfood},
  ];

  final items = [
    {
      'name': 'Cappuccino',
      'price': '150',
      'image': 'assets/images/cappuccino.png',
    },
    {
      'name': 'Latte',
      'price': '180',
      'image': 'assets/images/latte.png',
    },
    {
      'name': 'Espresso',
      'price': '120',
      'image': 'assets/images/espresso.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    _fadeController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _fade = CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      appBar: AppBar(
        backgroundColor: Colors.brown,
        title: const Text('Coffee Masters'),
        actions: [
          /// OFFER ICON
          IconButton(
            icon: const Icon(Icons.local_offer),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OfferPage()),
              );
            },
          ),

          /// CART ICON
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {},
              ),
              if (widget.cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${widget.cartCount}',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fade,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// CATEGORIES
              SizedBox(
  height: 70,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: categories.length,
    itemBuilder: (context, index) {
      final cat = categories[index];
      final String label = cat['label'] as String;
      final IconData icon = cat['icon'] as IconData;

      final isSelected = selectedCategory == label;

      return GestureDetector(
        onTap: () {
          setState(() => selectedCategory = label);
          widget.onCategoryTap(label);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          decoration: BoxDecoration(
            color: isSelected ? Colors.brown : Colors.brown.shade200,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    },
  ),
),


              const SizedBox(height: 24),

              const Text(
                'Popular Drinks',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _ProductCard(
                      item: item,
                      onAdd: () => widget.onAdd(item),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, String> item;
  final VoidCallback onAdd;

  const _ProductCard({required this.item, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        gradient:
            LinearGradient(colors: [Colors.brown, Colors.orange.shade300]),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Image.asset(item['image']!, height: 100),
          const SizedBox(height: 8),
          Text(item['name']!,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('₹${item['price']}'),
          const Spacer(),
          ElevatedButton(
            onPressed: onAdd,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.brown,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text('Add'),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
