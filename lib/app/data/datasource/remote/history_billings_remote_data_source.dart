import 'dart:convert';
import 'dart:typed_data';

import 'package:smart_ypac/app/data/models/list_history_billings_model.dart';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;

import '../../../utils/constant_utils.dart';
import '../../../utils/exception_utils.dart';

abstract class HistoryBillingsRemoteDataSource {
  Future<ListHistoryBillingsModel> getHistoryBillings(String accessToken);
  Future<Uint8List> printHistoryBilling(String idBilling, String accessToken);
}

class HistoryBillingsRemoteDataSourceImp
    implements HistoryBillingsRemoteDataSource {
  Client client = http.Client();

  @override
  Future<ListHistoryBillingsModel> getHistoryBillings(
    String accessToken,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/historys");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return ListHistoryBillingsModel.fromJson(jsonDecode(response.body));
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
  Future<Uint8List> printHistoryBilling(
    String idBilling,
    String accessToken,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/historys/cetak");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.post(
      url,
      headers: ConstantUtils.headers,
      body: jsonEncode({'id_ta': idBilling}),
    );
    if (response.statusCode == 200) {
      return response.bodyBytes;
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
