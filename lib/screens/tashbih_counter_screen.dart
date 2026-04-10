import 'package:flutter/material.dart';

import '../widgets/sections/tashbih/hero_section.dart';
import '../widgets/sections/tashbih/theme_section.dart';

class TashbihCounterScreen extends StatefulWidget {
  const TashbihCounterScreen({super.key, required this.title});

  final String title;

  @override
  State<TashbihCounterScreen> createState() => _TashbihCounterScreenState();
}

class _TashbihCounterScreenState extends State<TashbihCounterScreen> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          HeroSection(),
          ThemeSection(),
        ],
      ),
    );
  }
}