import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DetailsItemWidget extends StatelessWidget {
  const DetailsItemWidget(
      {super.key,
      required this.assetName,
      required this.text,
      required this.subText});
  final String assetName;
  final String text;
  final String subText;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(assetName),
        const SizedBox(width: 8),
        Text(text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            )),
        SizedBox(width: 8),
        Text(subText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            )),
      ],
    );
  }
}
