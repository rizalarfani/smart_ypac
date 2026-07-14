import 'package:smart_ypac/app/data/models/method_channel_model.dart';
import 'package:smart_ypac/app/data/models/payment_detail_model.dart';

class DetailTransaction {
  bool? status;
  Data? data;

  DetailTransaction({this.status, this.data});

  DetailTransaction.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  DataTransaction? detailTransaction;
  List<Steps>? steps;

  Data({this.detailTransaction, this.steps});

  Data.fromJson(Map<String, dynamic> json) {
    detailTransaction = json['detail_transaction'] != null
        ? DataTransaction.fromJson(json['detail_transaction'])
        : null;
    if (json['steps'] != null) {
      steps = <Steps>[];
      json['steps'].forEach((v) {
        steps!.add(Steps.fromJson(v));
      });
    }
  }
}

class DataTransaction {
  String? orderId;
  String? statusCode;
  String? statusMessage;
  String? transactionId;
  int? grossAmount;
  String? paymentType;
  String? transactionTime;
  String? expiredTime;
  String? transactionStatus;
  PaymentDetails? paymentDetails;
  MethodChannel? channel;
  String? customField1;

  DataTransaction({
    this.orderId,
    this.statusCode,
    this.statusMessage,
    this.transactionId,
    this.grossAmount,
    this.paymentType,
    this.transactionTime,
    this.expiredTime,
    this.transactionStatus,
    this.paymentDetails,
    this.channel,
    this.customField1,
  });

  DataTransaction.fromJson(Map<String, dynamic> json) {
    orderId = json['order_id'];
    statusCode = json['status_code'];
    statusMessage = json['status_message'];
    transactionId = json['transaction_id'];
    grossAmount = json['gross_amount'];
    paymentType = json['payment_type'];
    transactionTime = json['transaction_time'];
    expiredTime = json['expired_time'] ?? '';
    transactionStatus = json['transaction_status'];
    paymentDetails = json['payments'] != null
        ? PaymentDetails.fromJson(json['payments'])
        : null;
    channel = MethodChannel.fromJson(json['method_channel']);
    customField1 = json['custom_field1'];
  }
}

class Steps {
  String? name;
  List<String>? step;

  Steps({this.name, this.step});

  Steps.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    step = json['step'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['step'] = step;
    return data;
  }
}
