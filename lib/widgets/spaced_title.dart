import 'package:flutter/material.dart';

class SpacedTitle extends StatelessWidget {
  final String title;
  final TextStyle? titleTextStyle;
  final double? height;

  const SpacedTitle({
    super.key,
    required this.title,
    required this.titleTextStyle,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(title, style: titleTextStyle),
        SizedBox(height: height),
      ],
    );
  }
}