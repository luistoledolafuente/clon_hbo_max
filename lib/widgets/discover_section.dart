import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';

class DiscoverSection extends StatefulWidget {
  const DiscoverSection({super.key});

  @override
  State<DiscoverSection> createState() => _DiscoverSectionState();
}

class _DiscoverSectionState extends State<DiscoverSection> {
  int _activeGenreIndex = 1; // "Novelas" is active by default (index 1)

  Widget _genreTab(String name, int index) {
    final isActive = _activeGenreIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _activeGenreIndex = index),
      child: Text(
        name,
        style: TextStyle(
          color: isActive ? AppTheme.textWhite : const Color(0x4DFFFFFF),
          fontSize: isActive ? 22 : 18,
          fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          decoration: isActive ? TextDecoration.underline : TextDecoration.none,
          decorationColor: Colors.white,
          decorationThickness: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Título de la sección
          const Text(
            'DESCUBRE LO MEJOR EN',
            style: TextStyle(
              color: AppTheme.textWhite,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          // Selector de género horizontal con cheurones (Screenshot 6)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.chevron_left, color: AppTheme.textSecondary, size: 28),
              const SizedBox(width: 8),
              _genreTab(generosDescubre[0], 0),
              const SizedBox(width: 16),
              _genreTab(generosDescubre[1], 1),
              const SizedBox(width: 16),
              _genreTab(generosDescubre[2], 2),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: AppTheme.textWhite, size: 28),
            ],
          ),
          const SizedBox(height: 24),
          // Grid de novelas (2 columnas landscape como en Screenshot 6)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: novelasContenido.length,
            itemBuilder: (context, index) {
              final item = novelasContenido[index];
              return ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Imagen local
                    Image.asset(
                      item.imageUrl,
                      fit: BoxFit.cover,
                    ),
                    // Gradiente oscuro
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black87,
                          ],
                          stops: [0.5, 1.0],
                        ),
                      ),
                    ),
                    // Texto overlayed
                    Positioned(
                      bottom: 8,
                      left: 12,
                      right: 12,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (item.category.isNotEmpty) ...[
                            Text(
                              item.category,
                              style: const TextStyle(
                                color: AppTheme.lightPurple,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                          ],
                          Text(
                            item.title,
                            style: const TextStyle(
                              color: AppTheme.textWhite,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
