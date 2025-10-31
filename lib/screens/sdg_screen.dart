import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SDGScreen extends StatelessWidget {
  const SDGScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sustainable Development Goals'),
        backgroundColor: AppTheme.sdgGreen,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSDGCard(
              context,
              'SDG 2: Zero Hunger',
              AppTheme.sdgGreen,
              Icons.restaurant,
              '''
• Partner with local farmers for fresh ingredients
• Donate excess food to local communities
• Support food security initiatives in East Africa
• Promote sustainable agricultural practices
              ''',
            ),
            const SizedBox(height: 16),
            _buildSDGCard(
              context,
              'SDG 8: Decent Work & Economic Growth',
              AppTheme.sdgBlue,
              Icons.work,
              '''
• Provide fair wages and working conditions
• Support local employment in Kenya
• Invest in staff training and development
• Promote entrepreneurship in catering industry
              ''',
            ),
            const SizedBox(height: 16),
            _buildSDGCard(
              context,
              'SDG 12: Responsible Consumption & Production',
              AppTheme.sdgOrange,
              Icons.eco,
              '''
• Reduce food waste through careful planning
• Use eco-friendly packaging materials
• Source ingredients locally to reduce carbon footprint
• Implement sustainable waste management
              ''',
            ),
            const SizedBox(height: 24),
            Card(
              color: AppTheme.primaryColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Our Commitment',
                      style: Theme.of(context).textTheme.displayMedium!.copyWith(
                            color: Colors.white,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Milia Kitchen is committed to operating sustainably and contributing to the UN Sustainable Development Goals. We believe that great food and responsible business practices can go hand in hand.',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            color: Colors.white,
                          ),
                      textAlign: TextAlign.center,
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

  Widget _buildSDGCard(
    BuildContext context,
    String title,
    Color color,
    IconData icon,
    String content,
  ) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}