import 'package:expance_app/data/local/model/filter_model.dart';

abstract class ExpenseState{}

class ExpenseInitialState extends ExpenseState{}
class ExpenseLoadingState extends ExpenseState{}
class ExpenseSuccessState extends ExpenseState{}
class ExpenseLoadedState extends ExpenseState{
  List<FilterExpenseModel> expenses;
  ExpenseLoadedState({required this.expenses});
}
class ExpenseErrorState extends ExpenseState{
  String errorMsg;
  ExpenseErrorState({required this.errorMsg});
}