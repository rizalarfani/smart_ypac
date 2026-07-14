import 'dart:convert';

import 'package:smart_ypac/app/data/models/checkout_model.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/data/models/list_payment_channel_model.dart';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;
import 'package:smart_ypac/app/data/models/list_transaction_model.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';

abstract class TransactionRemoteDataSource {
  Future<ListPaymentChannelModel> getListPaymentChannel(String accessToken);
  Future<ListTransactionModel> getListTransaction(String accessToken);
  Future<CheckoutModel> checkout(String accessToken, Map<String, dynamic> data);
  Future<DetailTransaction> getDetailTransaction(
    String accessToken,
    transactionId,
  );
}

class TransactionRemoteDataSourceImplement
    implements TransactionRemoteDataSource {
  Client client = http.Client();
  @override
  Future<ListPaymentChannelModel> getListPaymentChannel(
    String accessToken,
  ) async {
    Uri url = Uri.parse(
      "${ConstantUtils.baseUrl}/transactions/payment/channel",
    );
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return ListPaymentChannelModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw NotFoundException(message: jsonDecode(response.body)['message']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<CheckoutModel> checkout(
    String accessToken,
    Map<String, dynamic> data,
  ) async {
    Uri url = Uri.parse(
      "${ConstantUtils.baseUrl}/transactions/payment/checkout",
    );
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.post(
      url,
      headers: ConstantUtils.headers,
      body: jsonEncode(data),
    );
    if (response.statusCode == 200) {
      return CheckoutModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw NotFoundException(message: jsonDecode(response.body)['message']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<DetailTransaction> getDetailTransaction(
    String accessToken,
    transactionId,
  ) async {
    Uri url = Uri.parse(
      "${ConstantUtils.baseUrl}/transactions/payment/status?transaction_id=$transactionId",
    );
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return DetailTransaction.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw NotFoundException(message: jsonDecode(response.body)['message']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<ListTransactionModel> getListTransaction(String accessToken) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/transactions");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return ListTransactionModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      throw NotFoundException(message: jsonDecode(response.body)['message']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }
}
