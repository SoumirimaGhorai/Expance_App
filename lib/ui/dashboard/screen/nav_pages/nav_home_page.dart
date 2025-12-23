import 'dart:math';

import 'package:expance_app/data/local/model/cat_model.dart';
import 'package:expance_app/data/local/model/expance_model.dart';
import 'package:expance_app/domain/constants/app_constants.dart';
import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavHomePage extends StatelessWidget {
  List<String> mFilters = ["Date-wise", "Month-wise", "Year-wise", "Cat-wise"];
  int selectedFilterValue = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(21.0),
        child: Column(
          children: [
            SizedBox(height: 40),
            Row(
              children: [
                Icon(Icons.lightbulb_circle),
                SizedBox(width: 2),
                Text(
                  "Monety",
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Icon(Icons.search_rounded),
              ],
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundImage: NetworkImage(
                  "https://cdn-icons-png.flaticon.com/512/6858/6858504.png",
                ),
                backgroundColor: Colors.amber.shade500,
              ),
              title: Text("Morning"),
              titleTextStyle: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
              subtitleTextStyle: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              subtitle: Text("Blazkowsky"),
              trailing: DropdownMenu(
                dropdownMenuEntries: List.generate(mFilters.length, (index){
                  return DropdownMenuEntry(value: index, label: mFilters[index]);
                }),
                initialSelection: selectedFilterValue,
                onSelected: (value) {
                  selectedFilterValue = value!;
                  context.read<ExpenseBloc>().add(FetchExpenseEvent(filter: selectedFilterValue));
                },
                width: 150,
                textStyle: TextStyle(fontSize: 14),
                selectedTrailingIcon: Icon(Icons.keyboard_arrow_up_rounded, size: 16),
                trailingIcon: Icon(Icons.keyboard_arrow_down_rounded, size: 16),
                inputDecorationTheme: InputDecorationThemeData(
                    fillColor: Colors.blue.shade50,
                    contentPadding: EdgeInsets.symmetric(horizontal: 11),
                    filled: true,
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none
                    )
                ),
              ),
            ),

      Expanded(
              child: BlocBuilder<ExpenseBloc, ExpenseState>(
                builder: (_, state) {
                  if (state is ExpenseLoadingState) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is ExpenseErrorState) {
                    return Center(child: Text(state.errorMsg));
                  }

                  if (state is ExpenseLoadedState) {
                    return state.expenses.isNotEmpty
                        ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        expenseCard(),
                        Text(
                          'Expense List',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 11),
                        Expanded(
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: state.expenses.length,
                            itemBuilder: (_, index) {
                              return Container(
                                padding: EdgeInsets.all(16),
                                margin: EdgeInsets.only(bottom: 11),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(11),
                                  border: Border.all(
                                    color: Colors.black.withAlpha(50),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          state.expenses[index].title,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          state.expenses[index].bal
                                              .toString(),
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Divider(),
                                    ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      physics: NeverScrollableScrollPhysics(),
                                      itemCount: state
                                          .expenses[index]
                                          .allExp
                                          .length,
                                      itemBuilder: (_, childIndex) {
                                        ExpenseModel eachExp = state
                                            .expenses[index]
                                            .allExp[childIndex];

                                        CatModel eachCat = AppConstants
                                            .mCat
                                            .firstWhere((eachCat) {
                                          return eachCat.catId ==
                                              eachExp.catId;
                                        });
                                        String catImgUrl =
                                            eachCat.catImgUrl;

                                        return ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: Container(
                                            width: 50,
                                            height: 50,
                                            decoration: BoxDecoration(
                                              color: Colors
                                                  .primaries[Random()
                                                  .nextInt(
                                                Colors
                                                    .primaries
                                                    .length,
                                              )]
                                                  .shade50,
                                              borderRadius:
                                              BorderRadius.circular(
                                                5,
                                              ),
                                            ),
                                            child: Center(
                                              child: Padding(
                                                padding:
                                                const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: Image.asset(
                                                  catImgUrl,
                                                ),
                                              ),
                                            ),
                                          ),
                                          title: Text(
                                            eachExp.title,
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          subtitle: Text(
                                            eachExp.desc,
                                            style: TextStyle(),
                                          ),
                                          trailing: Text(
                                            eachExp.amt.toString(),
                                            style: TextStyle(
                                              color: eachExp.type != 0
                                                  ? Colors.green
                                                  : Colors.red,
                                              fontSize: 16,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    )
                        : Center(child: Text("No expenses found"));
                  }



                  return Container();
                },
              ),
            ),
          ],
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
                    style: TextStyle(fontSize: 17,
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