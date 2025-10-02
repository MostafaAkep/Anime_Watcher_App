import 'package:anime_watcher/core/constants/colors_constants.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 32,
        vertical: 8,
      ),
      child: Row(
        children: [
          const Spacer(),
          Text(
            'Upgrade Plan',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: ColorsConstants.darkText,
            ),
          ),
          const Spacer(),
          CloseButton(),
        ],
      ),
    );
  }
}
