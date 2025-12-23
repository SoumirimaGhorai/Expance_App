import 'package:expance_app/data/local/model/expance_model.dart';

abstract class ExpenseEvent {}

class AddExpenseEvent extends ExpenseEvent{
  ExpenseModel newExpense;
  AddExpenseEvent({required this.newExpense});
}

class FetchExpenseEvent extends ExpenseEvent{
  int filter;
  FetchExpenseEvent({this.filter = 0});
}