import 'dart:convert';

import 'package:smart_ypac/app/data/models/cancel_installment_model.dart';
import 'package:smart_ypac/app/data/models/detail_billing_model.dart';
import 'package:smart_ypac/app/data/models/list_billings_model.dart';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;
import 'package:smart_ypac/app/data/models/piutang_model.dart';
import 'package:smart_ypac/app/data/models/select_installment_model.dart';

import '../../../utils/constant_utils.dart';
import '../../../utils/exception_utils.dart';

abstract class BillingsRemoteDataSource {
  Future<ListBillingsModel> getBillings(String accessToken);
  Future<SelectInstallmentModel> selectInstallment(
    String accessToken,
    int idBillings,
    int installmentMethod,
  );
  Future<CancelInstallmentModel> cancelInstallment(
    String accessToken,
    int idBilling,
  );
  Future<DetailBillingModel> getDetailBilling(
    String accessToken,
    int idBilling,
  );
  Future<PiutangModel> getPiutang(String accessToken);
}

class BillingsRemoteDataSoruceImplement implements BillingsRemoteDataSource {
  Client client = http.Client();

  @override
  Future<ListBillingsModel> getBillings(String accessToken) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/billings");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return ListBillingsModel.fromJson(jsonDecode(response.body));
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
  Future<SelectInstallmentModel> selectInstallment(
    String accessToken,
    int idBillings,
    int installmentMethod,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/billings/installment/select");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.post(
      url,
      headers: ConstantUtils.headers,
      body: jsonEncode({
        'id_billing': idBillings,
        'installment_method': installmentMethod,
      }),
    );
    if (response.statusCode == 200) {
      return SelectInstallmentModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<CancelInstallmentModel> cancelInstallment(
    String accessToken,
    int idBilling,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/billings/installment/cancel");
    ConstantUtils.headers['Content-Type'] = 'application/x-www-form-urlencoded';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.delete(
      url,
      headers: ConstantUtils.headers,
      body: {'id_billing': idBilling.toString()},
    );

    if (response.statusCode == 200) {
      return CancelInstallmentModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 403) {
      throw ForbiddenException(message: jsonDecode(response.body)['message']);
    } else if (response.statusCode == 401) {
      throw UnauthorizedException(
        message: jsonDecode(response.body)['message'],
      );
    } else {
      throw Exception(response.body);
    }
  }

  @override
  Future<DetailBillingModel> getDetailBilling(
    String accessToken,
    int idBilling,
  ) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/billings/detail/$idBilling");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);
    if (response.statusCode == 200) {
      return DetailBillingModel.fromJson(jsonDecode(response.body));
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
  Future<PiutangModel> getPiutang(String accessToken) async {
    Uri url = Uri.parse("${ConstantUtils.baseUrl}/billings/piutang");
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    Response response = await client.get(url, headers: ConstantUtils.headers);

    if (response.statusCode == 200) {
      return PiutangModel.fromJson(jsonDecode(response.body));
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
