import 'package:expance_app/data/local/helper/db_helper.dart';
import 'package:expance_app/domain/constants/app_routes.dart';
import 'package:expance_app/on_boarding/bloc/user_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
      MultiBlocProvider(providers: [
        BlocProvider(
          create: (context) => UserBloc(dbHelper: DbHelper.getInstance()),
        ),
        BlocProvider(
          create: (context) => ExpenseBloc(dbHelper: DbHelper.getInstance()),
        )
      ], child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppRoutes.splashPage,
      routes: AppRoutes.mRoutes,
    );
  }
}