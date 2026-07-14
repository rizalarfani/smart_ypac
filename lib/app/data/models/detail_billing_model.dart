import 'package:smart_ypac/app/data/models/payments_model.dart';

class DetailBillingModel {
  bool? status;
  String? message;
  Data? data;

  DetailBillingModel({this.status, this.message, this.data});

  DetailBillingModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  List<PaymentsModel>? payments;

  Data({this.payments});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['payments'] != null) {
      payments = <PaymentsModel>[];
      json['payments'].forEach((v) {
        payments!.add(PaymentsModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (payments != null) {
      data['payments'] = payments!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
