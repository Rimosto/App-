import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gallery'),
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1546833999-b9f581a1996d',
            'Food Presentation',
          ),
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38',
            'Delicious Dishes',
          ),
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1565958011703-44f9829ba187',
            'Catering Setup',
          ),
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1563379926898-05f4575a45d8',
            'Event Catering',
          ),
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1555244162-803834f70033',
            'Chef Preparation',
          ),
          _buildGalleryItem(
            'https://images.unsplash.com/photo-1414235077428-338989a2e8c0',
            'Fine Dining',
          ),
        ],
      ),
    );
  }

  Widget _buildGalleryItem(String imageUrl, String title) {
    return Card(
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(4),
                  topRight: Radius.circular(4),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            color: AppTheme.primaryColor,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}