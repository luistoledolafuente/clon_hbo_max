import 'package:flutter/material.dart';
import '../theme.dart';
import '../data/mock_data.dart';

class FaqSection extends StatefulWidget {
  const FaqSection({super.key});

  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  int? _itemAbierto;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Preguntas frecuentes',
            style: TextStyle(
              color: AppTheme.textWhite,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          ...faqs.asMap().entries.map((entry) {
            final index = entry.key;
            final faq = entry.value;
            final isOpen = _itemAbierto == index;
            return Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppTheme.borderLight.withValues(alpha: 0.5),
                  ),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Pregunta
                  InkWell(
                    onTap: () {
                      setState(() {
                        _itemAbierto = isOpen ? null : index;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              faq.question,
                              style: const TextStyle(
                                color: AppTheme.textSecondary,
                                fontSize: 24,
                              ),
                            ),
                          ),
                          Transform.rotate(
                            angle: isOpen ? 1.5708 : 0,
                            child: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Respuesta (animada)
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        faq.answer,
                        style: const TextStyle(
                          color: AppTheme.textWhite,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                    ),
                    crossFadeState: isOpen
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 200),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
