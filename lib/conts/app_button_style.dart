import 'package:flutter/material.dart';

class AppButtonStyle {
  static final buttonCirclePadding4 = ElevatedButton.styleFrom(
    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(5)), // Adjust radius as needed
    ),
  );
}