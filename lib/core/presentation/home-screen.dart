import 'package:flutter/material.dart';
import 'package:work_shop1/core/constants/app-strings.dart';
import 'package:work_shop1/core/constants/app_colors.dart';
import 'package:work_shop1/core/routing/routes.dart';
import 'package:work_shop1/core/widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center
          ,children: [
        CustomBottom(
          text: AppSrings.gold,
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.goldScreen);
          },
          color: AppColors.GoldColor,
        ),
        SizedBox(
height: 20,
        )
        ,CustomBottom(
          text: AppSrings.silver,
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.silverScreen);

          },
          color: AppColors.SilverColor,
        ),
      ]),
    );
  }
}
