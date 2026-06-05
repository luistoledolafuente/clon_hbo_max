import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';

class FeaturedSection extends StatelessWidget {
  const FeaturedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Título Centrado como en Screenshot 5
          const Text(
            'Estrenos de los que no pararás de hablar',
            style: TextStyle(
              color: AppTheme.textWhite,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          // Grid 2x2 horizontal (landscape) de imágenes de estrenos
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5, // Ratio horizontal (landscape)
            ),
            itemCount: estrenosImagenes.length,
            itemBuilder: (context, index) {
              final item = estrenosImagenes[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  item.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppTheme.cardBackground,
                    child: const Center(
                      child: Icon(Icons.broken_image, color: AppTheme.textSecondary),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
