import 'package:flutter/material.dart';
import 'package:tasbih_counter/widgets/spaced_title.dart';

import '../../../conts/app_button_style.dart';
import '../../../conts/app_text_style.dart';

class CountTashbihSection extends StatelessWidget {
  const CountTashbihSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      padding: EdgeInsets.all(15),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: AssetImage("assets/images/count_tashbih_card.png"),
          fit: BoxFit.fill,
          opacity: 0.30
        ),
      ),

      child: Column(
        children: [
          SpacedTitle(title: 'Start Your Day To Count Tasbih', titleTextStyle: AppTextStyle.titleBlack16w700, height: 10,),

          ElevatedButton(
              onPressed: (){},
              style: AppButtonStyle.buttonCirclePadding4,
              child: Text("Get Started", style: AppTextStyle.titleViolet12w600,)
          ),
        ],
      ),
    );
  }
}
