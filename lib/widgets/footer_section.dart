import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 16),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.borderLight, width: 0.5),
        ),
      ),
      child: Column(
        children: [
          // Large logo at the bottom
          Image.asset(
            hboLogoUrl,
            height: 55,
            color: Colors.white,
          ),
          const SizedBox(height: 32),
          // Links del footer en columnas
          Wrap(
            spacing: 32,
            runSpacing: 8,
            children: footerLinks.map((link) {
              return Text(
                link,
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          // Copyright
          const Text(
            '©2025 WarnerMedia Direct Latin America, LLC. Todos los derechos reservados. HBO Max se usa bajo licencia.',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
