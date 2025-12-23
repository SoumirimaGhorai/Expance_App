import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/screen/nav_pages/nav_home_page.dart';
import 'package:expance_app/ui/dashboard/screen/nav_pages/nav_stat_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expance_app/domain/constants/app_routes.dart';

class DashBoardPage extends StatefulWidget {
  const DashBoardPage({super.key});

  @override
  State<DashBoardPage> createState() => _DashBoardPageState();
}

class _DashBoardPageState extends State<DashBoardPage> {
  @override
  void initState() {
    super.initState();
    context.read<ExpenseBloc>().add(FetchExpenseEvent());
  }

  List<Widget> mNavPages = [
    NavHomePage(),
    NavStatsPage(),
    Container(),
    NavStatsPage(),
    NavHomePage(),
  ];

  int mSelectedIndex = 0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: AppBar(title: Text('DashBoard')),
      body: mNavPages[mSelectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: mSelectedIndex,
        selectedItemColor: Colors.pink.shade200,
        unselectedItemColor: Colors.black.withAlpha(50),
        iconSize: 25,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index){
          mSelectedIndex = index;
          if(mSelectedIndex==2){
            Navigator.pushNamed(context, AppRoutes.addExpensePage);
          } else {
            setState(() {

            });
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Stats"),
          BottomNavigationBarItem(icon: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
                color: Colors.pink.shade200,
                borderRadius: BorderRadius.circular(11)
            ),
            child: Icon(Icons.add, color: Colors.white,),
          ), label: "Add"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none_rounded), label: "Stats"),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle_outlined), label: "Stats"),
        ],
      ),
      /*floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.pushNamed(context, AppRoutes.addExpensePage);
      }, child: Icon(Icons.add),),*/
    );
  }
}