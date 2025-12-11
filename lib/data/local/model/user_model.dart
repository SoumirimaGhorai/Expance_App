import 'package:expance_app/data/local/helper/db_helper.dart';

class UserModel {
  int? id;
  String email;
  String mobNo;
  String name;
  String pass;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.mobNo,
    required this.pass,
  });

  /// map -> model
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
        id: map[DbHelper.columnUserId],
        name: map[DbHelper.columnUserName],
        email: map[DbHelper.columnUserEmail],
        mobNo: map[DbHelper.columnUserMobNo],
        pass: map[DbHelper.columnUserPass]);
  }

  /// model -> map
  Map<String, dynamic> toMap() {
    return {
      DbHelper.columnUserEmail: email,
      DbHelper.columnUserName: name,
      DbHelper.columnUserMobNo: mobNo,
      DbHelper.columnUserPass: pass,
    };
  }
}