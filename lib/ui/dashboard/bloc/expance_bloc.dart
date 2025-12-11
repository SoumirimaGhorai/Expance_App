import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:expance_app/data/local/helper/db_helper.dart';
import 'package:expance_app/data/local/model/expance_model.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';

class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final DbHelper dbHelper;

  ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()) {

    // 🔹 Add Expense
    on<AddExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      bool isAdded = await dbHelper.addExpense(newExp: event.newExpense);

      if (isAdded) {
        emit(ExpenseSuccessState());

        List<ExpenseModel> all = await dbHelper.fetchAllExpenses();
        emit(ExpenseLoadedState(expenses: all));
      } else {
        emit(ExpenseErrorState(errorMsg: "Failed to add expense"));
      }
    });

    // 🔹 Fetch All Expenses
    on<FetchExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      List<ExpenseModel> all = await dbHelper.fetchAllExpenses();
      emit(ExpenseLoadedState(expenses: all));
    });
    on<DeleteExpenseEvent>((event, emit) async {
      emit(ExpenseLoadingState());

      bool isDeleted = await dbHelper.deleteExpense(event.id);

      if (isDeleted) {
        List<ExpenseModel> all = await dbHelper.fetchAllExpenses();
        emit(ExpenseLoadedState(expenses: all));
      } else {
        emit(ExpenseErrorState(errorMsg: "Failed to delete expense"));
      }
    });
  }
}




// import 'package:expance_app/data/local/helper/db_helper.dart';
// import 'package:expance_app/data/local/model/expance_model.dart';
// import 'package:expance_app/ui/dashboard/bloc/expanse_event.dart';
// import 'package:expance_app/ui/dashboard/bloc/expanse_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState>{
//   DbHelper dbHelper;
//   ExpenseBloc({required this.dbHelper}) : super(ExpenseInitialState()){
//
//     on<AddExpenseEvent>((event, emit) async{
//
//       emit(ExpenseLoadingState());
//
//       bool isAdded = await dbHelper.addExpense(newExp: event.newExpense);
//
//       if(isAdded){
//         emit(ExpenseSuccessState());
//         List<ExpenseModel> allExp = await dbHelper.fetchAllExpenses();
//         emit(ExpenseLoadedState(expenses: allExp));
//       } else {
//         emit(ExpenseErrorState(errorMsg: "Something went wrong"));
//       }
//
//     });
//
//     on<FetchExpenseEvent>((event, emit) async{
//       emit(ExpenseLoadingState());
//       List<ExpenseModel> allExp = await dbHelper.fetchAllExpenses();
//       emit(ExpenseLoadedState(expenses: allExp));
//     });
//
//   }
//
//
// }