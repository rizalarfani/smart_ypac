import 'dart:convert';

import 'package:http/http.dart';
import 'package:smart_ypac/app/data/models/login_model.dart';
import 'package:smart_ypac/app/data/models/logout_model.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;

import '../../../utils/exception_utils.dart';

abstract class AuthRemoteDataSource {
  Future<LoginModel> login(String username, String password);
  Future<LogoutModel> logout(String accessToken);
  Future<LoginModel> refreshToken(String refreshToken);
}

class AuthRemoteDataSourceImplement implements AuthRemoteDataSource {
  Client client = http.Client();

  @override
  Future<LoginModel> login(String username, String password) async {
    Uri url = Uri.parse('${ConstantUtils.baseUrl}/auth/login');
    ConstantUtils.headers['Content-Type'] = 'application/json';
    Map body = {'nis': username, 'password': password};
    Response response = await client.post(
      url,
      headers: ConstantUtils.headers,
      body: jsonEncode(body),
    );
    if (response.statusCode == 200) {
      return LoginModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      final message = jsonDecode(response.body)['message'];
      throw UnauthorizedException(message: message);
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<LogoutModel> logout(String accessToken) async {
    Uri url = Uri.parse('${ConstantUtils.baseUrl}/auth/logout');
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.post(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return LogoutModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      final message = jsonDecode(response.body)['message'];
      throw UnauthorizedException(message: message);
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<LoginModel> refreshToken(String refreshToken) async {
    Uri url = Uri.parse('${ConstantUtils.baseUrl}/auth/refreshToken');
    ConstantUtils.headers['Content-Type'] = 'application/json';
    Map body = {'refresh_token': refreshToken};
    Response response = await client.post(
      url,
      headers: ConstantUtils.headers,
      body: jsonEncode(body),
    );
    if (response.statusCode == 200) {
      return LoginModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      final message = jsonDecode(response.body)['message'];
      throw UnauthorizedException(message: message);
    } else {
      throw Exception(response.body);
    }
  }
}
