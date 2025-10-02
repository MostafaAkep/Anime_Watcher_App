import 'package:anime_watcher/core/constants/colors_constants.dart';
import 'package:flutter/material.dart';

class TitleSection extends StatelessWidget {
  const TitleSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: const [
          Text(
            'Seamless Anime\nExperience, Ad-Free.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ColorsConstants.darkText,
              fontSize: 28,
              height: 1.2,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Enjoy unlimited anime streaming without\ninterruptions.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ColorsConstants.mediumGray,
              fontSize: 15,
              height: 1.4,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
