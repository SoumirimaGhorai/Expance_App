import 'package:expance_app/data/local/helper/db_helper.dart';

class ExpenseModel {
  int? eid;
  int? uid;
  num amt;
  num bal;
  int type;
  int catId;
  String title;
  String desc;
  String createdAt;

  ExpenseModel({
    this.eid,
    this.uid,
    required this.amt,
    required this.bal,
    required this.type,
    required this.catId,
    required this.title,
    required this.desc,
    required this.createdAt,
  });

  factory ExpenseModel.fromMap(Map<String, dynamic> map) => ExpenseModel(
    eid: map[DbHelper.columnExpenseId],
    uid: map[DbHelper.columnUserId],
    amt: map[DbHelper.columnExpenseAmt],
    bal: map[DbHelper.columnExpenseBal],
    type: map[DbHelper.columnExpenseType],
    catId: map[DbHelper.columnExpenseCatId],
    title: map[DbHelper.columnExpenseTitle],
    desc: map[DbHelper.columnExpenseDesc],
    createdAt: map[DbHelper.columnExpenseCreatedAt],
  );

  Map<String, dynamic> toMap() => {
    DbHelper.columnUserId: uid,
    DbHelper.columnExpenseAmt: amt,
    DbHelper.columnExpenseBal: bal,
    DbHelper.columnExpenseType: type,
    DbHelper.columnExpenseCatId: catId,
    DbHelper.columnExpenseTitle: title,
    DbHelper.columnExpenseDesc: desc,
    DbHelper.columnExpenseCreatedAt: createdAt,
  };
}