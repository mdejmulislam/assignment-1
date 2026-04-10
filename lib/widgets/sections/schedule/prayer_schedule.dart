import 'package:flutter/material.dart';

import '../../home/prayer_schedule_item.dart';

class PrayerSchedule extends StatelessWidget {
  const PrayerSchedule({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      spacing: 2,
      children: [
        PrayerScheduleItem(label: "Fajr", time: "5:20 AM",),
        PrayerScheduleItem(label: "Dhuhr", time: "1:30 PM",),
        PrayerScheduleItem(label: "Asr", time: "5:15 PM",),
        PrayerScheduleItem(label: "Maghrib", time: "6:30 PM",),
        PrayerScheduleItem(label: "Isha", time: "8:15 PM",),
      ],
    );
  }
}