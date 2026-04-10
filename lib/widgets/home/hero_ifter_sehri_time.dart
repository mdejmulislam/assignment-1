import 'package:flutter/material.dart';

import '../../conts/app_text_style.dart';

class IfterSehriTime extends StatelessWidget {
  final String textTime;

  const IfterSehriTime({
    super.key,
    required this.textTime
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 3.5, horizontal: 13),

      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white
      ),

      child: Text(textTime, style: AppTextStyle.titleViolet10w500,),
    );
  }
}