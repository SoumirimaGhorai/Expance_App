import 'package:expance_app/data/local/helper/db_helper.dart';
import 'package:expance_app/data/local/model/cat_model.dart';
import 'package:expance_app/data/local/model/expance_model.dart';
import 'package:expance_app/data/local/model/filter_model.dart';
import 'package:expance_app/domain/constants/app_constants.dart';
import 'package:expance_app/ui/dashboard/bloc/expance_bloc.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  DbHelper dbHelper;


  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()) {
    on<AddExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      bool isAdded = await dbHelper.addExpense(newExp: event.newExpense);

      if (isAdded) {
        emit(ExpenseSuccessState());
        List<ExpenseModel> allExp = await dbHelper.fetchAllExpenses();
        emit(ExpenseLoadedState(expenses: filterExpenses(expenses: allExp)));
      } else {
        emit(ExpenseErrorState(errorMsg: "Something went wrong"));
      }
    });

    on<FetchExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());
      List<ExpenseModel> allExp = await dbHelper.fetchAllExpenses();
      emit(ExpenseLoadedState(expenses: filterExpenses(expenses: allExp, filterFlag: event.filter)));
    });
  }

  ///0->Date-wise
  ///1->Month-wise
  ///2->Year-wise
  ///3->Cat-wise
  List<FilterExpenseModel> filterExpenses({
    required List<ExpenseModel> expenses,
    int filterFlag = 0,
  }) {
    List<FilterExpenseModel> mFilterExpenses = [];
    ///date wise


    if(filterFlag<3) {

      DateFormat df = DateFormat.yMMMMd();

      if(filterFlag==1){
        df = DateFormat.yMMMM();
      } else if(filterFlag==2){
        df = DateFormat.y();
      }

      List<String> uniqueDates = [];

      for (ExpenseModel eachExp in expenses) {
        String eachDate = df.format(
          DateTime.fromMillisecondsSinceEpoch(int.parse(eachExp.createdAt)),
        );
        if (!uniqueDates.contains(eachDate)) {
          uniqueDates.add(eachDate);
        }
      }
      print(uniqueDates);

      for (String eachDate in uniqueDates) {
        num eachDateBal = 0;
        List<ExpenseModel> eachDateExp = [];

        for (ExpenseModel eachExp in expenses) {
          String expDate = df.format(
            DateTime.fromMillisecondsSinceEpoch(int.parse(eachExp.createdAt)),
          );

          if (expDate == eachDate) {
            eachDateExp.add(eachExp);
            if (eachExp.type == 0) {
              eachDateBal -= eachExp.amt;
            } else {
              eachDateBal += eachExp.amt;
            }
          }
        }

        mFilterExpenses.add(
          FilterExpenseModel(
            title: eachDate,
            bal: eachDateBal,
            allExp: eachDateExp,
          ),
        );
      }
    } else {
      ///cat wise
      for (CatModel eachCat  in AppConstants.mCat) {
        num eachCatBal = 0;
        List<ExpenseModel> eachCatExp = [];

        for (ExpenseModel eachExp in expenses) {

          if (eachExp.catId == eachCat.catId) {
            eachCatExp.add(eachExp);
            if (eachExp.type == 0) {
              eachCatBal -= eachExp.amt;
            } else {
              eachCatBal += eachExp.amt;
            }
          }
        }

        if(eachCatExp.isNotEmpty){
          mFilterExpenses.add(
            FilterExpenseModel(
              title: eachCat.catTitle,
              bal: eachCatBal,
              allExp: eachCatExp,
            ),
          );
        }
      }
    }

    return mFilterExpenses;
  }
}

