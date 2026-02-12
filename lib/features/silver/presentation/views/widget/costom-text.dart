import 'package:flutter/material.dart';
import 'package:work_shop1/core/constants/app_colors.dart';

class CustomSilverText extends StatelessWidget {
  const CustomSilverText({super.key, required this.text});

  final String text; //

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: AppColors.GoldColor      ),
    );
  }
}