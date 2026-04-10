import 'package:flutter/material.dart';

import '../conts/app_text_style.dart';

class PrimaryHeading extends StatelessWidget {
  const PrimaryHeading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20),
      alignment: Alignment.topLeft,
      child: Text("Add Theme", style: AppTextStyle.titleBlack16w700),
    );
  }
}
