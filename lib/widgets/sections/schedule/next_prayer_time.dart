import 'package:flutter/material.dart';

import '../../../conts/app_text_style.dart';
import '../../spaced_title.dart';

class NextPrayerTime extends StatelessWidget {
  const NextPrayerTime({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SpacedTitle(title: "Next prayer: Asr in 2 hours, 17 minutes", titleTextStyle: AppTextStyle.titleWhite10w500,),
              SpacedTitle(title: "4:26 PM", titleTextStyle: AppTextStyle.textWhite14w500,),
            ]
        ),
      ),
    );
  }
}