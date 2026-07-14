import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;
import 'package:smart_ypac/app/utils/constant_utils.dart';

import '../../../utils/exception_utils.dart';
import '../../models/change_profile_model.dart';

abstract class AccountRemoteDataSource {
  Future<UserData> getAccountUser(String accessToken);
  Future<ChangeProfileModel> changeProfile(
    String accessToken,
    String email,
    String fullName,
    String dateBirth,
    String placeBirth,
    String address,
    String phone,
    File? imageProfile,
  );
}

class AccountRemoteDataSourceImplement implements AccountRemoteDataSource {
  Client client = http.Client();

  @override
  Future<UserData> getAccountUser(String accessToken) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/account");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return UserData.fromJson(jsonDecode(response.body)['data']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else if (response.statusCode == 404) {
      throw NotFoundException(message: jsonDecode(response.body)['message']);
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<ChangeProfileModel> changeProfile(
    String accessToken,
    String email,
    String fullName,
    String dateBirth,
    String placeBirth,
    String address,
    String phone,
    File? imageProfile,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/account/profile/change");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';

    var request = http.MultipartRequest('POST', url);

    request.headers.addAll(ConstantUtils.headers);
    request.fields['fullname'] = fullName;
    request.fields['email'] = email;
    request.fields['address'] = address;
    request.fields['place_birth'] = placeBirth;
    request.fields['date_birth'] = dateBirth;
    request.fields['phone'] = phone;

    if (imageProfile != null) {
      http.MultipartFile imageFile = await http.MultipartFile.fromPath(
        'photo_profile',
        imageProfile.path,
      );
      request.files.add(imageFile);
    }

    var send = await request.send();
    var response = await http.Response.fromStream(send);
    if (send.statusCode == 200) {
      return ChangeProfileModel.fromJson(jsonDecode(response.body));
    } else if (send.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else if (send.statusCode == 403) {
      throw ForbiddenException(message: jsonDecode(response.body)['message']);
    } else {
      throw Exception(response.body);
    }
  }
}
