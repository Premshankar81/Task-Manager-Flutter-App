import 'package:flutter/material.dart';
import 'package:task_manager/route/routes.dart';
import 'package:task_manager/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splashScreen,
      routes: Routes.routes,
    );
  }
}
