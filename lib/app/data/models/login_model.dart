import 'package:smart_ypac/app/data/models/user_model.dart';

class LoginModel {
  bool? status;
  String? message;
  UserData? userData;
  String? accessToken;
  String? refreshToken;
  String? tokenType;
  int? expiresAt;

  LoginModel({
    this.status,
    this.message,
    this.userData,
    this.accessToken,
    this.tokenType,
    this.refreshToken,
    this.expiresAt,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      status: json['status'],
      message: json['message'],
      userData: UserData.fromJson(json['data'] as Map<String, dynamic>),
      accessToken: json['access_token'] ?? json['access_token'],
      refreshToken: json['refresh_token'] ?? json['refresh_token'],
      tokenType: json['token_type'] ?? json['token_type'],
      expiresAt: json['expired_at'] ?? json['expired_at'],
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
