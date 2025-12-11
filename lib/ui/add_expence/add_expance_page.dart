import 'package:expance_app/data/local/model/expance_model.dart';
import 'package:expance_app/domain/constants/app_constants.dart';
import 'package:expance_app/domain/constants/app_routes.dart';
import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
import 'package:expance_app/utils/ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AddExpensePage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amtController = TextEditingController();

  List<String> mExpType = ["Debit", "Credit"];
  String selectedType = "Debit";
  DateTime? selectedDate;
  DateFormat df = DateFormat.yMMMMEEEEd();
  int selectedCatIndex = -1;
  bool isAdding = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Expense')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: AppDecoration.mDecoration(
                label: "Title",
                hint: "Enter your title here..",
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: descController,
              decoration: AppDecoration.mDecoration(
                label: "Desc",
                hint: "Enter your desc here..",
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: amtController,
              decoration: AppDecoration.mDecoration(
                label: "Amount",
                hint: "Enter your amount here..",
              ),
            ),
            SizedBox(height: 11),
            /*StatefulBuilder(
              builder: (context, ss) {
                return DropdownButton(
                  value: selectedType,
                  items: mExpType.map((e) {
                    return DropdownMenuItem(value: e, child: Text(e));
                  }).toList(),
                  onChanged: (value) {
                    selectedType = value!;
                    ss(() {});
                  },
                );
              },
            ),*/
            DropdownMenu(
              onSelected: (v) {
                selectedType = v!;
              },
              width: double.infinity,
              label: Text('Expense Type'),
              inputDecorationTheme: InputDecorationTheme(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21),
                  borderSide: BorderSide(width: 1),
                ),
              ),
              initialSelection: selectedType,
              dropdownMenuEntries: List.generate(mExpType.length, (index) {
                return DropdownMenuEntry(
                  value: mExpType[index],
                  label: mExpType[index],
                );
              }),
            ),
            SizedBox(height: 11),
            StatefulBuilder(
              builder: (context, ss) {
                return InkWell(
                  onTap: () async {
                    selectedDate = await showDatePicker(
                      context: context,
                      firstDate: DateTime.now().subtract(Duration(days: 732)),
                      lastDate: DateTime.now(),
                    );
                    ss(() {});
                  },
                  child: Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      border: Border.all(),
                    ),
                    child: Center(
                      child: Text(df.format(selectedDate ?? DateTime.now())),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 11),
            StatefulBuilder(
              builder: (context, ss) {
                return InkWell(
                  onTap: () async {
                    showModalBottomSheet(
                      context: context,
                      builder: (_) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 21.0),
                          child: GridView.builder(
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                            ),
                            itemCount: AppConstants.mCat.length,
                            itemBuilder: (_, index) {
                              return InkWell(
                                onTap: () {
                                  selectedCatIndex = index;
                                  ss(() {});
                                  Navigator.pop(context);
                                },
                                child: Column(
                                  children: [
                                    Image.asset(
                                      AppConstants.mCat[index].catImgUrl,
                                      width: 50,
                                      height: 50,
                                    ),
                                    Text(AppConstants.mCat[index].catTitle),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      border: Border.all(),
                    ),
                    child: Center(
                      child: selectedCatIndex >= 0
                          ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            AppConstants.mCat[selectedCatIndex].catImgUrl,
                            width: 40,
                            height: 40,
                          ),
                          Text(
                            " - ${AppConstants.mCat[selectedCatIndex].catTitle}",
                          ),
                        ],
                      )
                          : Text("Select Category"),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 11),
            SizedBox(
              width: double.infinity,
              child: BlocConsumer<ExpenseBloc, ExpenseState>(
                  listener: (_, state){

                    if(state is ExpenseLoadingState){
                      isAdding = true;
                    }

                    if(state is ExpenseErrorState){
                      isAdding = false;
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(state.errorMsg), backgroundColor: Colors.red,)
                      );
                    }

                    if(state is ExpenseSuccessState){
                      isAdding = false;
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Expense added successfully!!"), backgroundColor: Colors.green,)
                      );
                      Navigator.pop(context);
                    }

                  },
                  builder: (context, state) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink.shade200,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        context.read<ExpenseBloc>().add(
                          AddExpenseEvent(
                            newExpense: ExpenseModel(
                              amt: double.parse(amtController.text),
                              bal: 0,
                              type: selectedType == "Debit" ? 0 : 1,
                              catId: AppConstants.mCat[selectedCatIndex].catId,
                              title: titleController.text,
                              desc: descController.text,
                              createdAt: (selectedDate ?? DateTime.now())
                                  .millisecondsSinceEpoch
                                  .toString(),
                            ),
                          ),
                        );
                      },
                      child: isAdding ? Row(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(width: 11),
                          Text('Adding Expense..'),
                        ],
                      ) : Text('Add Expense'),
                    );
                  }
              ),
            ),
          ],
        ),
      ),
    );
  }
}