import 'package:flutter/material.dart';
import '../widgets/sdg_badge.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Milia Kitchen'),
        actions: [
          IconButton(
            icon: const Icon(Icons.eco),
            onPressed: () {
              Navigator.pushNamed(context, '/sdg');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section
            Container(
              height: 400,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-4.0.3&auto=format&fit=crop&w=1770&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.transparent,
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Delight in Every Bite',
                        style: Theme.of(context).textTheme.displayLarge!.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Sustainable Catering Service in Kenya & East Africa',
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: Colors.white,
                            ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/contact');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                        ),
                        child: const Text('Book Our Services'),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // SDG Impact Section
            Container(
              padding: const EdgeInsets.all(24),
              color: AppTheme.backgroundColor,
              child: Column(
                children: [
                  Text(
                    'Our Sustainable Impact',
                    style: Theme.of(context).textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Supporting UN Sustainable Development Goals through responsible catering',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SDGBadge(
                        sdgNumber: 2,
                        title: 'Zero Hunger',
                        color: AppTheme.sdgGreen,
                      ),
                      SDGBadge(
                        sdgNumber: 8,
                        title: 'Economic Growth',
                        color: AppTheme.sdgBlue,
                      ),
                      SDGBadge(
                        sdgNumber: 12,
                        title: 'Responsible Consumption',
                        color: AppTheme.sdgOrange,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Quick Actions
            Container(
              padding: const EdgeInsets.all(24),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildActionCard(
                    context,
                    Icons.restaurant_menu,
                    'Our Menu',
                    AppTheme.primaryColor,
                    '/menu',
                  ),
                  _buildActionCard(
                    context,
                    Icons.photo_library,
                    'Gallery',
                    AppTheme.secondaryColor,
                    '/gallery',
                  ),
                  _buildActionCard(
                    context,
                    Icons.info,
                    'About Us',
                    AppTheme.sdgGreen,
                    '/about',
                  ),
                  _buildActionCard(
                    context,
                    Icons.contact_page,
                    'Contact',
                    AppTheme.sdgBlue,
                    '/contact',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
    String route,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(context, route);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}