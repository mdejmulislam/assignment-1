import 'package:flutter/material.dart';

import '../../conts/app_text_style.dart';

class CategoryCardItem extends StatelessWidget {
  final String categoryImage;
  final String categoryTitle;
  final Widget? screen;

  const CategoryCardItem(
    {
      super.key,
      required this.categoryImage,
      required this.categoryTitle,
      this.screen
    }
  );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: screen == null
          ? null
          : () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => screen!),
        );
      },
      child: Container(
        width: 76,
        height: 64,

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          color: Colors.white,
        ),

        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(categoryImage, width: 30, height: 30, fit: BoxFit.cover,),
              SizedBox(height: 3),
              Text(categoryTitle, style: AppTextStyle.titleBlack10w500,)
            ]
        ),
      )
    );
  }
}