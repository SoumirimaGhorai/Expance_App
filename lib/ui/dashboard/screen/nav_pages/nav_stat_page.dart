import 'package:expance_app/data/local/model/filter_model.dart';
import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavStatsPage extends StatelessWidget {
  List<FilterExpenseModel> mFilterExpenses = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text('Stats')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 11.0,right: 11),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Stats'),
                expenseCard(),
                SizedBox(height: 20,),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Expense Breakdown",style: TextStyle(fontSize: 17,fontWeight: FontWeight.w700),),
                    Container(padding:  EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: Color(0xffE6E7F9), borderRadius: BorderRadius.circular(12),),
                      child: Row(
                        children: [Text("This month"), Icon(Icons.arrow_drop_down)],
                      ),
                    ),
                  ],),
                Text('Limit \$900 / week',textAlign: TextAlign.left,),
                BlocBuilder<ExpenseBloc, ExpenseState>(
                  builder: (context, state) {
                    if (state is ExpenseLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (state is ExpenseErrorState) {
                      return Center(child: Text(state.errorMsg));
                    }
      
                    if (state is ExpenseLoadedState) {
                      mFilterExpenses = state.expenses;
                      return mFilterExpenses.length>=7 ? SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: getGraphUI(),
                      ): getGraphUI();
                    }
                    return Container();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget getGraphUI(){
    return Container(
      width: 1000,
      padding: EdgeInsets.only(top: 16, bottom: 16, left: 7),
      height: 400,
      color: Colors.pink.shade200,
      child: BarChart(
        BarChartData(
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (index, td) {
                  print(index);
                  var items = mFilterExpenses[index.toInt()].title.split(" ");
                  return Text(
                    "${items[1]}${items[0].substring(0, 3)}",
                    style: TextStyle(color: Colors.white),
                  );
                },
              ),
            ),
          ),
          borderData: FlBorderData(
            border: Border.all(color: Colors.white),
          ),
          maxY: 20000,
          gridData: FlGridData(),
          barGroups: List.generate(mFilterExpenses.length, (
              index,
              ) {
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: mFilterExpenses[index].bal.toDouble()>0 ? mFilterExpenses[index].bal.toDouble() : mFilterExpenses[index].bal.toDouble()*-1,
                  color: Colors.white,
                  width: 15,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(2),
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
  Widget expenseCard() {
    return Container(
      width: double.infinity,
      height: 160,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff6674D3),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Expense total",
                    style: TextStyle(
                        color: Colors.white70)),
                SizedBox(height: 8),
                Text(
                  "\$3,734",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  "+\$240 than last month",
                  style: TextStyle(
                      color: Colors.orangeAccent,
                      fontSize: 12),
                ),
              ],
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset("assets/icons/homeImage.png"),
            ],
          )
        ],
      ),
    );
  }
}