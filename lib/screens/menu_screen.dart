import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Menu'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuCategory(
            context,
            'Buffet Packages',
            'KES 1,500 per person',
            'https://images.unsplash.com/photo-1606755962773-d324e3833248',
            [
              'Grilled Chicken (Locally sourced)',
              'Beef Stew (Sustainable farming)',
              'Vegetable Curry (Organic produce)',
              'Rice & Salad (Fresh ingredients)',
            ],
          ),
          const SizedBox(height: 16),
          _buildMenuCategory(
            context,
            'Wedding Catering',
            'Custom Packages',
            'https://images.unsplash.com/photo-1511795409834-ef04bbd61622',
            [
              'Hors D\'oeuvres (Eco-friendly serving)',
              'Signature Entrees (Local specialties)',
              'Desserts (Artisanal preparation)',
              'Beverages (Sustainable sourcing)',
            ],
          ),
          const SizedBox(height: 16),
          _buildMenuCategory(
            context,
            'Corporate Events',
            'KES 1,200 per person',
            'https://images.unsplash.com/photo-1563379926898-05f4575a45d8',
            [
              'Finger Foods (Zero-waste approach)',
              'Canapés (Local ingredients)',
              'Plated Dinners (Portion control)',
              'Refreshments (Sustainable packaging)',
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCategory(
    BuildContext context,
    String title,
    String price,
    String imageUrl,
    List<String> items,
  ) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 150,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.secondaryColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        price,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...items.map((item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Icon(
                            Icons.eco,
                            color: AppTheme.sdgGreen,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item,
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    )),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/contact');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Inquire About This Package'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}