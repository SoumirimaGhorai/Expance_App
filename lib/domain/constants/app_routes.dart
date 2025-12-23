import 'package:expance_app/ui/add_expence/add_expance_page.dart';
import 'package:expance_app/ui/dashboard/screen/dashboard_page.dart';
import 'package:expance_app/ui/login/login_page.dart';
import 'package:expance_app/ui/sign_up/sign_up_page.dart';
import 'package:expance_app/ui/splash/splash_page.dart';
import 'package:flutter/material.dart';


class AppRoutes{

  static const String splashPage = "/";
  static const String loginPage = "/login";
  static const String signUpPage = "/signUp";
  static const String dashBoardPage = "/dashBoard";
  static const String addExpensePage = "/addExpense";

  static Map<String, WidgetBuilder> mRoutes = {
    splashPage: (context) => SplashPage(),
    loginPage: (context) => LoginPage(),
    signUpPage: (context) => SignUpPage(),
    dashBoardPage: (context) => DashBoardPage(),
    addExpensePage: (context) => AddExpensePage(),
  };

}