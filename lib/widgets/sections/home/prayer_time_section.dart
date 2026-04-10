import 'package:flutter/material.dart';

import '../../../conts/app_text_style.dart';
import '../../spaced_title.dart';
import '../schedule/next_prayer_time.dart';
import '../schedule/prayer_schedule.dart';
import '../schedule/prayer_time_day_item.dart';

class PrayerTimeSection extends StatelessWidget {
  const PrayerTimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 16, horizontal: 20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage("assets/images/prayer_time_schedule_card.png"),
          fit: BoxFit.fill,
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 26),
        child: Column(
          children: [
            SpacedTitle(title: "Today", titleTextStyle: AppTextStyle.titleWhite16w500, height: 1),
            SpacedTitle(title: "12 Mar 2024", titleTextStyle: AppTextStyle.titleGray100w400, height: 11),

            Row(
              children: [
                PrayerTimeDayItem(backgroundColor: Colors.white, label: "Today", textStyle: AppTextStyle.titleViolet12w500,),
                PrayerTimeDayItem(label: "30 Day", textStyle: AppTextStyle.titleWhite12w500,),
              ],
            ),

            NextPrayerTime(),

            PrayerSchedule(),
          ],
        ),
      ),
    );
  }
}










