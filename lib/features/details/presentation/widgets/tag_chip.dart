import 'package:flutter/material.dart';
import '../../../../common/widgets/app_chip.dart';

class TagChip extends StatelessWidget {
  final String label;
  const TagChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return AppChip(label: label);
  }
}
