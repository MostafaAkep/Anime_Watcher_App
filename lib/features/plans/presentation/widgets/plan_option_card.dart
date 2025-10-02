import 'package:flutter/material.dart';
import '../../../../common/widgets/app_card.dart';

class PlanOptionCard extends StatelessWidget {
  final String title;
  final String priceLabel;
  final String cadenceLabel;
  final String footnote;
  final bool selected;
  final VoidCallback? onTap;

  const PlanOptionCard({
    super.key,
    required this.title,
    required this.priceLabel,
    required this.cadenceLabel,
    required this.footnote,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final Color background =
        selected ? scheme.primaryContainer : scheme.surface;
    final Color foreground =
        selected ? scheme.onPrimaryContainer : scheme.onSurface;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AppCard(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: foreground, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(priceLabel,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                    color: foreground,
                                    fontWeight: FontWeight.w700)),
                        const SizedBox(width: 6),
                        Text(cadenceLabel,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: foreground.withOpacity(0.8))),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(footnote,
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: foreground.withOpacity(0.8))),
                  ],
                ),
              ),
              Icon(selected ? Icons.check_circle : Icons.circle_outlined,
                  color: foreground),
            ],
          ),
        ),
      ),
    );
  }
}
