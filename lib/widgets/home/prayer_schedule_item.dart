import 'package:flutter/material.dart';

import '../../conts/app_text_style.dart';

class PrayerScheduleItem extends StatelessWidget {
  final String label;
  final String time;

  const PrayerScheduleItem({
    super.key,
    required this.label,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 11.5),
        decoration: BoxDecoration(
            color: Colors.white
        ),
        child: Column(
          children: [
            Text(label, style: AppTextStyle.titleViolet12w500,),
            Text(time, style: AppTextStyle.textViolet10w500,),
          ],
        ),
      ),
    );
  }
}