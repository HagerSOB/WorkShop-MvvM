import 'package:flutter/material.dart';
import 'package:work_shop1/core/presentation/home-screen.dart';
import 'package:work_shop1/features/gold/presentation/views/widget/gold-screen.dart';
import 'package:work_shop1/features/silver/presentation/views/widget/silver-screen.dart';
import 'routes.dart';

class AppRouter {
 static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const HomeScreen();
          },
        );

      case AppRoutes.goldScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const GoldView();
            },);
      case AppRoutes.silverScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const SlverView();
          },);



      default:
        return MaterialPageRoute(
          builder: (context) {
            return const Scaffold(
              body: Center(child: Text('No route defined')),
            );
          },
        );
    }
  }
}