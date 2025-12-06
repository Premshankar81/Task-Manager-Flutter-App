import 'dart:async';
import 'package:task_manager/services/api_client.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreen extends StatefulWidget {
  static String tag = '/BHSplashScreen';

  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    init();
  }

  init() async {
    Timer(const Duration(seconds: 5), () async {
      finish(context);
      var token = await ApiClient.getAccessToken();
      if (token == null) {
        Navigator.pushReplacementNamed(context, "/login");
      } else {
        Navigator.pushReplacementNamed(context, "/dashboard");
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF377DFF),
      body: Center(
        child: SvgPicture.asset('images/task_mng.svg', height: 250, width: 250),
      ),
    );
  }
}
