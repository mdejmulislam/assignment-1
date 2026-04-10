import 'package:flutter/material.dart';
import 'package:tasbih_counter/screens/tashbih_counter_screen.dart';
import 'package:tasbih_counter/widgets/spaced_title.dart';

import '../../../conts/app_text_style.dart';
import '../../home/category_card_item.dart';

class CategoriesSection extends StatelessWidget {
  const CategoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 18, horizontal: 10),

      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/categories_section_image.png"),
          fit: BoxFit.fill,
          opacity: 0.30
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            SpacedTitle(title: 'Category', titleTextStyle: AppTextStyle.titleBlack16w700, height: 12,),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 12,
              children: [
                CategoryCardItem(categoryImage: "assets/images/categories/dua.png", categoryTitle: "Prayer Time",),
                CategoryCardItem(categoryImage: "assets/images/categories/tashbih.png", categoryTitle: "Tashbih", screen: TashbihCounterScreen(title: "Tashbih counter")),
                CategoryCardItem(categoryImage: "assets/images/categories/dua.png", categoryTitle: "Dua"),
                CategoryCardItem(categoryImage: "assets/images/categories/quran.png", categoryTitle: "Quran"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
