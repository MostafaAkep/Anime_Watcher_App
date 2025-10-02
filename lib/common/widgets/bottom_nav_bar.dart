import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants/images_constants.dart';
import '../../core/constants/colors_constants.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: ColorsConstants.white,
        boxShadow: [
          BoxShadow(
            color: ColorsConstants.cardShadow,
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            context,
            icon: ImagesConstants.homeIcon,
            label: 'Home',
            index: 0,
            isSelected: currentIndex == 0,
          ),
          _buildNavItem(
            context,
            icon: ImagesConstants.menuIcon,
            label: 'Library',
            index: 1,
            isSelected: currentIndex == 1,
          ),
          _buildNavItem(
            context,
            icon: ImagesConstants.searchIcon,
            label: 'Search',
            index: 2,
            isSelected: currentIndex == 2,
          ),
          _buildNavItem(
            context,
            icon: ImagesConstants.universalIcon,
            label: 'Explore',
            index: 3,
            isSelected: currentIndex == 3,
          ),
          _buildNavItem(
            context,
            icon: ImagesConstants.settingIcon,
            label: 'Settings',
            index: 4,
            isSelected: currentIndex == 4,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context, {
    required String icon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? ColorsConstants.navSelectedBackground
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: isSelected
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    icon,
                    width: 24,
                    height: 24,
                    colorFilter: const ColorFilter.mode(
                      ColorsConstants.navSelectedText,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    label,
                    style: const TextStyle(
                      color: ColorsConstants.navSelectedText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              )
            : SvgPicture.asset(
                icon,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  ColorsConstants.navUnselectedText,
                  BlendMode.srcIn,
                ),
              ),
      ),
    );
  }
}
