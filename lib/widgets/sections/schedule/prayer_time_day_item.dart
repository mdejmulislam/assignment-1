

import 'package:flutter/material.dart';

class PrayerTimeDayItem extends StatelessWidget {
  final Color? backgroundColor;
  final String label;
  final TextStyle ? textStyle;

  const PrayerTimeDayItem({
    super.key,
    this.backgroundColor,
    required this.label,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(vertical: 6.5),
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          border: Border(
            bottom: BorderSide(
              color: Colors.white,
              width: 2.0,
            ),
          ),
        ),
        child: Text(label, style: textStyle,),
      ),
    );
  }
}