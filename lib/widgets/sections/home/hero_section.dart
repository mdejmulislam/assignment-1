import 'package:flutter/material.dart';
import 'package:tasbih_counter/widgets/spaced_title.dart';

import '../../../conts/app_text_style.dart';
import '../../home/hero_ifter_sehri_time.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage("assets/images/timing_card.png"),
          fit: BoxFit.fill,
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 23),
        child: Column(
          children: [
            SpacedTitle(title: 'Today', titleTextStyle: AppTextStyle.titleWhite16w700, height: 4,),
            SpacedTitle(title: '1st Ramadan 4445', titleTextStyle: AppTextStyle.titleWhite14w500, height: 4,),
            SpacedTitle(title: 'Tuesday, 12 Mar 2024', titleTextStyle: AppTextStyle.titleGray100w400, height: 16,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                IfterSehriTime(textTime: "Ifter time - 6:15 pm"),
                IfterSehriTime(textTime: "Sehri time - 4: 30 am"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
