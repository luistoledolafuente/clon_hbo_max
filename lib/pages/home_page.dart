import 'package:flutter/material.dart';
import '../widgets/hbo_app_bar.dart';
import '../widgets/hero_planes.dart';
import '../widgets/content_grid.dart';
import '../widgets/featured_section.dart';
import '../widgets/discover_section.dart';
import '../widgets/faq_section.dart';
import '../widgets/footer_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Scroll principal
          SingleChildScrollView(
            child: Column(
              children: [
                const HeroPlanes(),
                const ContentGrid(),
                const FeaturedSection(),
                const DiscoverSection(), // Nueva sección de "Descubre lo mejor en" (Screenshot 6)
                const FaqSection(),
                const FooterSection(),
                const SizedBox(height: 32),
              ],
            ),
          ),
          // AppBar flotante encima del scroll
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HboAppBar(),
          ),
        ],
      ),
    );
  }
}
