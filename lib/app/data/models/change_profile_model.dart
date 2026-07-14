import 'package:smart_ypac/app/data/models/user_model.dart';

class ChangeProfileModel {
  bool? status;
  String? message;
  UserData? userData;

  ChangeProfileModel({this.status, this.message, this.userData});

  factory ChangeProfileModel.fromJson(Map<String, dynamic> json) {
    return ChangeProfileModel(
      status: json['status'],
      message: json['message'],
      userData: UserData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

class UserData {
  final User? user;
  UserData({this.user});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(user: User.fromJson(json['user'] as Map<String, dynamic>));
  }
}
