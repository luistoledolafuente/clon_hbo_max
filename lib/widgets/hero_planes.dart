import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';
import 'plan_card.dart';

class HeroPlanes extends StatefulWidget {
  const HeroPlanes({super.key});

  @override
  State<HeroPlanes> createState() => _HeroPlanesState();
}

class _HeroPlanesState extends State<HeroPlanes> {
  int _tabSeleccionado = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Section: Collage background
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage(heroBackgroundUrl),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withValues(alpha: 0.65),
                BlendMode.darken,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
            child: Column(
              children: [
                const SizedBox(height: 80),
                // Large Centered HBO Max Logo
                Image.asset(
                  hboLogoUrl,
                  height: 75,
                  color: Colors.white,
                ),
                const SizedBox(height: 24),
                // Main text
                const Text(
                  'Los planes empiezan desde',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'S/.17,90/mes',
                  style: TextStyle(
                    color: AppTheme.textWhite,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                // SUSCRÍBETE AHORA Button
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'SUSCRÍBETE AHORA',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
        // Bottom Section: Solid dark background
        Container(
          width: double.infinity,
          color: Colors.black, // Solid black background
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
          child: Column(
            children: [
              // Subtitle
              const Text(
                'ELIGE EL MEJOR PLAN PARA TI',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              // Tabs: Anual en cuotas / Mensual
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: AppTheme.borderLight.withValues(alpha: 0.2),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _tabItem('Anual En Cuotas', 0, 'Ahorra 33%'),
                    const SizedBox(width: 32),
                    _tabItem('Mensual', 1, null),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Vertical Stack of Plan Cards (as seen in Screenshot 2 & 3)
              Column(
                children: planes
                    .map((plan) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: PlanCard(plan: plan),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
              // Disclaimer
              const Text(
                '*Full HD, 4K Ultra HD y Dolby Atmos no están disponibles en todo el contenido de cada plan. El contenido en vivo en los planes Estándar y Platino puede contener publicidad. Las descargas pueden estar limitadas de acuerdo con el tipo de contenido. Para más información, help.hbomax.com/plans. Ahorro basado en un plan anual vs. su versión mensual si es pagado por 12 meses.',
                style: TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 12,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tabItem(String text, int index, String? badge) {
    final isSelected = _tabSeleccionado == index;
    return GestureDetector(
      onTap: () => setState(() => _tabSeleccionado = index),
      child: Container(
        padding: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? Colors.white : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSelected
                    ? AppTheme.textWhite
                    : AppTheme.textSecondary,
                fontSize: 18,
              ),
            ),
            if (badge != null) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                height: 18,
                decoration: BoxDecoration(
                  color: const Color(0xFF131315),
                  borderRadius: BorderRadius.circular(2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.35),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Color(0xFF3F8CFF),
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
