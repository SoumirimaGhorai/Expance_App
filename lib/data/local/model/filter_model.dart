import 'package:expance_app/data/local/model/expance_model.dart';

class FilterExpenseModel {
  String title;
  num bal;
  List<ExpenseModel> allExp;

  FilterExpenseModel({
    required this.title,
    required this.bal,
    required this.allExp,
  });
}