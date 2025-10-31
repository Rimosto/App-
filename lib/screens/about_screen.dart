import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Us'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Our Story',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'At Milia Kitchen, we are passionate about bringing the flavors of East Africa to your dining table. Our mission is to delight in every bite by crafting memorable, delicious meals for your special events.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Founded with a love for authentic East African cuisine, we combine traditional recipes with modern culinary techniques to create unforgettable dining experiences.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Whether it\'s an intimate gathering or a grand celebration, our team is dedicated to providing exceptional service and mouthwatering dishes that will leave your guests impressed.',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: AppTheme.sdgGreen.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.eco, color: AppTheme.sdgGreen),
                        const SizedBox(width: 8),
                        Text(
                          'Our Sustainable Promise',
                          style: Theme.of(context).textTheme.displayMedium!.copyWith(
                                color: AppTheme.sdgGreen,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildSustainablePoint(
                      'Local Sourcing',
                      'We partner with local farmers and producers to support the East African economy',
                    ),
                    _buildSustainablePoint(
                      'Zero Waste',
                      'We minimize food waste through careful planning and composting',
                    ),
                    _buildSustainablePoint(
                      'Community Support',
                      'We donate excess food to local communities and food banks',
                    ),
                    _buildSustainablePoint(
                      'Eco-friendly Practices',
                      'We use sustainable packaging and energy-efficient equipment',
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

  Widget _buildSustainablePoint(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: AppTheme.sdgGreen, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(description),
              ],
            ),
          ),
        ],
      ),
    );
  }
}