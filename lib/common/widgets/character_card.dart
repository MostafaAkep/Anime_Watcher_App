import 'package:flutter/material.dart';
import '../../core/constants/colors_constants.dart';

class CharacterCard extends StatelessWidget {
  final String characterName;
  final String animeName;
  final String imagePath;
  final VoidCallback? onTap;

  const CharacterCard({
    super.key,
    required this.characterName,
    required this.animeName,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 108,
        height: 143,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            // Character image
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
                border: Border.all(
                  color: ColorsConstants.lightGray,
                  width: 2,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Character name
            Text(
              characterName,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: ColorsConstants.darkText,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            // Anime name
            Text(
              animeName,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w400,
                color: ColorsConstants.mediumGray,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
