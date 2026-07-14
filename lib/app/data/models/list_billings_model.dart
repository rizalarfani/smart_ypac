import 'package:smart_ypac/app/data/models/billings_model.dart';

class ListBillingsModel {
  bool? status;
  String? message;
  Data? data;

  ListBillingsModel({this.status, this.message, this.data});

  ListBillingsModel.fromJson(Map<String, dynamic> json) {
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
  List<Billings>? billings;

  Data({this.billings});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['billings'] != null) {
      billings = <Billings>[];
      json['billings'].forEach((v) {
        billings!.add(Billings.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (billings != null) {
      data['billings'] = billings!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
