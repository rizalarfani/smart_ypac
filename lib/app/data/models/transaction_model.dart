import 'package:smart_ypac/app/data/models/method_channel_model.dart';
import 'package:smart_ypac/app/data/models/payment_detail_model.dart';

class TransactionModel {
  String? id;
  String? nikNim;
  String? orderId;
  String? statusCode;
  String? statusMessage;
  String? transactionId;
  String? grossAmount;
  String? paymentType;
  String? transactionTime;
  String? expiredTime;
  String? transactionStatus;
  String? alias;
  PaymentDetails? paymentDetail;
  MethodChannel? channel;
  String? dateCreated;

  TransactionModel({
    this.id,
    this.nikNim,
    this.orderId,
    this.statusCode,
    this.statusMessage,
    this.transactionId,
    this.grossAmount,
    this.paymentType,
    this.transactionTime,
    this.expiredTime,
    this.transactionStatus,
    this.alias,
    this.paymentDetail,
    this.channel,
    this.dateCreated,
  });

  TransactionModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nikNim = json['nik_nim'];
    orderId = json['order_id'];
    statusCode = json['status_code'];
    statusMessage = json['status_message'];
    transactionId = json['transaction_id'];
    grossAmount = json['gross_amount'];
    paymentType = json['payment_type'];
    transactionTime = json['transaction_time'];
    expiredTime = json['expired_time'] ?? '';
    transactionStatus = json['transaction_status'];
    alias = json['alias'];
    paymentDetail = PaymentDetails.fromJson(json['payments']);
    channel = MethodChannel.fromJson(json['method_channel']);
    dateCreated = json['date_created'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['nik_nim'] = nikNim;
    data['order_id'] = orderId;
    data['status_code'] = statusCode;
    data['status_message'] = statusMessage;
    data['transaction_id'] = transactionId;
    data['gross_amount'] = grossAmount;
    data['payment_type'] = paymentType;
    data['transaction_time'] = transactionTime;
    data['transaction_status'] = transactionStatus;
    data['alias'] = alias;
    data['date_created'] = dateCreated;
    return data;
  }
}
