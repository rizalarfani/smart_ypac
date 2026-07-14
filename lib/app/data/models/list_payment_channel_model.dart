import 'package:smart_ypac/app/data/models/payment_channel_model.dart';

class ListPaymentChannelModel {
  bool? status;
  String? message;
  Data? data;

  ListPaymentChannelModel({this.status, this.message, this.data});

  ListPaymentChannelModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<PaymentChannelModel>? paymentChannels;

  Data({this.paymentChannels});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['payment_channel'] != null) {
      paymentChannels = <PaymentChannelModel>[];
      json['payment_channel'].forEach((v) {
        paymentChannels!.add(PaymentChannelModel.fromJson(v));
      });
    }
  }
}
