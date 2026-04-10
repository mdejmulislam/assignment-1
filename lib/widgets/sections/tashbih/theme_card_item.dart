import 'package:flutter/material.dart';

class ThemeCardItem extends StatelessWidget {
  final String image;

  const ThemeCardItem({
    super.key,
    required this.image
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 155,

        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(5),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
        ),
      ),
    );
  }
}