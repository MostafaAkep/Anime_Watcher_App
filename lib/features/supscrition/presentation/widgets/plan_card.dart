import 'package:anime_watcher/core/constants/colors_constants.dart';
import 'package:anime_watcher/core/constants/images_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlanCard extends StatelessWidget {
  final String title;
  final String price;
  final String cadence;
  final String description;
  final bool selected;
  final bool isLight;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.title,
    required this.price,
    required this.cadence,
    required this.description,
    required this.selected,
    required this.onTap,
    this.isLight = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color cardColor = isLight
        ? ColorsConstants.white
        : ColorsConstants.darkBlue;
    final Color textPrimary = isLight
        ? ColorsConstants.darkText
        : ColorsConstants.white;
    final Color textSecondary = isLight
        ? ColorsConstants.mediumGray
        : const Color(0xFFB9B7D3);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isLight
              ? [
                  BoxShadow(
                    color: ColorsConstants.cardShadow,
                    blurRadius: 24,
                    offset: const Offset(0, 12),
                  ),
                ]
              : null,
          border: isLight
              ? Border.all(color: const Color(0xFFE9E7F7))
              : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PlanIcon(isLight: isLight),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      _SelectIndicator(
                        selected: selected,
                        isLight: isLight,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price,
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        cadence,
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      color: textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectIndicator extends StatelessWidget {
  final bool selected;
  final bool isLight;
  const _SelectIndicator({
    required this.selected,
    required this.isLight,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SvgPicture.asset(
        selected
            ? ImagesConstants.checkIcon
            : ImagesConstants.circleIcon,
      ),
    );
  }
}

class _PlanIcon extends StatelessWidget {
  final bool isLight;
  const _PlanIcon({required this.isLight});

  @override
  Widget build(BuildContext context) {
    return Image.asset(ImagesConstants.subPlan);
  }
}
