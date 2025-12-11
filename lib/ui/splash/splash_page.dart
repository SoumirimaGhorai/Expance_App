import 'dart:async';

import 'package:expance_app/domain/constants/app_constants.dart';
import 'package:expance_app/domain/constants/app_routes.dart';
import 'package:expance_app/domain/constants/img_constant.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 2), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int id = prefs.getInt("UserId") ?? 0;

      String nextPage = id>0 ? AppRoutes.dashBoardPage : AppRoutes.loginPage;

      Navigator.pushReplacementNamed(
        context,
        nextPage,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ImageConstants.ic_logo, width: 200, height: 200),
            SizedBox(height: 11),
            Text(AppConstants.app_name, style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),),
          ],
        ),
      ),
    );
  }
}