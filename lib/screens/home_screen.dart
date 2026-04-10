import 'package:flutter/material.dart';

import '../widgets/sections/home/count_tashbih_section.dart';
import '../widgets/sections/home/categories_section.dart';
import '../widgets/sections/home/hero_section.dart';
import '../widgets/sections/home/prayer_time_section.dart';
import 'tashbih_counter_screen.dart';

class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key, required this.title});

  final String title;

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  int currentIndex = 0;

  final List<Widget> screens = [
    MyHomeScreen(title: 'Home',),
    TashbihCounterScreen(title: "Tasbih Counter"),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
        child: Column(children: [
          HeroSection(),
          CategoriesSection(),
          CountTashbihSection(),
          PrayerTimeSection(),
        ]),
      );
  }
}

