import 'package:flutter/material.dart';
import '../../core/constants/colors_constants.dart';

class AppSectionTitle extends StatelessWidget {
  final String title;
  final EdgeInsetsGeometry padding;

  const AppSectionTitle(
      {super.key,
      required this.title,
      this.padding = const EdgeInsets.symmetric(vertical: 16)});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: ColorsConstants.darkText,
        ),
      ),
    );
  }
}
