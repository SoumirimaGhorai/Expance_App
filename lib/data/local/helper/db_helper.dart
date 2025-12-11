import 'dart:io';

import 'package:expance_app/data/local/model/expance_model.dart';
import 'package:expance_app/data/local/model/user_model.dart';
import 'package:expance_app/domain/constants/app_constants.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class DbHelper {
  DbHelper._();

  static DbHelper getInstance() => DbHelper._();

  Database? mDB;
  static const String DBName = "expensoDB.db";

  ///user table
  static const String tableUser = "user";
  static const String columnUserId = "u_id";
  static const String columnUserName = "u_name";
  static const String columnUserEmail = "u_email";
  static const String columnUserMobNo = "u_mob_no";
  static const String columnUserPass = "u_pass";

  ///expense table
  static const String tableExpense = "expense";
  static const String columnExpenseId = "e_id";
  static const String columnExpenseTitle = "e_title";
  static const String columnExpenseDesc = "e_desc";
  static const String columnExpenseAmt = "e_amt";
  static const String columnExpenseBal = "e_bal";
  static const String columnExpenseType = "e_type";

  ///1->credit, 0->debit
  static const String columnExpenseCatId = "e_cat_id";
  static const String columnExpenseCreatedAt = "e_created_at";

  Future<Database> initDB() async {
    mDB ??= await openDB();
    return mDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DBName);
    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        ///create all tables here
        ///user table
        db.execute(
          "create table $tableUser ( $columnUserId integer primary key autoincrement, $columnUserEmail text, $columnUserMobNo text, $columnUserName text, $columnUserPass text)",
        );

        ///expense table
        db.execute(
          "create table $tableExpense ( $columnExpenseId integer primary key autoincrement, $columnExpenseTitle text, $columnExpenseDesc text, $columnUserId integer, $columnExpenseCatId integer, $columnExpenseType integer, $columnExpenseAmt real, $columnExpenseBal real, $columnExpenseCreatedAt text)",
        );
      },
    );
  }

  ///queries
  ///1->success, 2->failure, 3->email already exists
  Future<int> createUser({required UserModel newUser}) async {
    var db = await initDB();

    bool check = await checkIfEmailAlreadyExists(email: newUser.email);

    if (!check) {
      ///insert user
      int rowsEffected = await db.insert(tableUser, newUser.toMap());

      if (rowsEffected > 0) {
        return 1;
      } else {
        return 2;
      }
    } else {
      ///email already exists
      return 3;
    }
  }

  Future<bool> checkIfEmailAlreadyExists({required String email}) async {
    var db = await initDB();

    List<Map<String, dynamic>> userList = await db.query(
      tableUser,
      where: "$columnUserEmail = ?",
      whereArgs: [email],
    );

    return userList.isNotEmpty;
  }

  ///1->success, 2->pass incorrect, 3->email invalid
  Future<int> authenticateUser({
    required String email,
    required String pass,
  }) async {
    var db = await initDB();

    bool emailCheck = await checkIfEmailAlreadyExists(email: email);
    if (emailCheck) {
      List<Map<String, dynamic>> userList = await db.query(
        tableUser,
        where: "$columnUserEmail = ? and $columnUserPass = ?",
        whereArgs: [email, pass],
      );
      if (userList.isNotEmpty) {
        ///success
        SharedPreferences prefs = await SharedPreferences.getInstance();
        prefs.setInt(AppConstants.pref_key_user_id, userList[0][columnUserId]);
        return 1;
      } else {
        ///pass incorrect
        return 2;
      }
    } else {
      ///email not found
      return 3;
    }
  }

  ///expense
  ///add expense
  Future<bool> addExpense({required ExpenseModel newExp}) async {
    var db = await initDB();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    newExp.uid = prefs.getInt(AppConstants.pref_key_user_id);

    int rowsEffected = await db.insert(tableExpense, newExp.toMap());
    return rowsEffected > 0;
  }

  ///fetch expense
  Future<List<ExpenseModel>> fetchAllExpenses() async {
    var db = await initDB();
    List<ExpenseModel> mExpenses = [];

    SharedPreferences prefs = await SharedPreferences.getInstance();
    int uid = prefs.getInt(AppConstants.pref_key_user_id) ?? 0;

    List<Map<String, dynamic>> mData = await db.query(
      tableExpense,
      where: "$columnUserId = ?",
      whereArgs: ["$uid"],
    );

    for (Map<String, dynamic> eachExp in mData) {
      mExpenses.add(ExpenseModel.fromMap(eachExp));
    }

    return mExpenses;
  }

  Future<bool> deleteExpense(int id) async {
      var db = await Database;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await db.delete('expense', where: 'id = ?', whereArgs: [id]);
      return true;
    }

    }
  }
}