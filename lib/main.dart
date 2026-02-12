import 'package:flutter/material.dart';
import 'package:work_shop1/core/networking/dio-helper.dart';
import 'package:work_shop1/core/routing/app-router.dart';
import 'package:work_shop1/core/routing/routes.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
   await DioHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute:AppRoutes.homeScreen,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
