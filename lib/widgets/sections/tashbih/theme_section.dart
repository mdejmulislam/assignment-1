import 'package:flutter/material.dart';

import '../../primary_heading.dart';
import 'theme_card_item.dart';

class ThemeSection extends StatelessWidget {
  const ThemeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 20, horizontal: 16),

      child: Column(
        children: [
          PrimaryHeading(),

          SizedBox(
            width: double.infinity,
            child: Row(
              spacing: 12,
              children: [
                ThemeCardItem(image: "assets/images/theme_1.png",),
                ThemeCardItem(image: "assets/images/theme_2.png",),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
