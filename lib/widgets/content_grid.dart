import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';
import '../models/content_item.dart';

class ContentGrid extends StatelessWidget {
  const ContentGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Texto descriptivo en el centro/izq
          const Center(
            child: Text(
              'HBO Max es el lugar de las grandes historias, los dramas intensos y las mejores comedias.',
              style: TextStyle(
                color: AppTheme.textWhite,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 36),
          // Grid de contenido (2 columnas vertical como en Screenshot 4)
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.65, // Aspect ratio de póster vertical
            ),
            itemCount: contenidoDestacado.length,
            itemBuilder: (context, index) {
              final item = contenidoDestacado[index];
              return _contentCard(item);
            },
          ),
        ],
      ),
    );
  }

  Widget _contentCard(ContentItem item) {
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
          // Gradiente oscuro en la parte inferior para legibilidad del texto
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black,
                ],
                stops: [0.6, 1.0],
              ),
            ),
          ),
          // Textos overlayed
          Positioned(
            bottom: 12,
            left: 12,
            right: 12,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Categoría
                Text(
                  item.category,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (item.badge != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    item.badge!,
                    style: const TextStyle(
                      color: AppTheme.lightPurple,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 4),
                // Título
                Text(
                  item.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
