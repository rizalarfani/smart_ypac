import 'package:smart_ypac/app/data/models/transaction_model.dart';

class ListTransactionModel {
  bool? status;
  String? message;
  Data? data;

  ListTransactionModel({this.status, this.message, this.data});

  ListTransactionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  List<TransactionModel>? transaction;

  Data({this.transaction});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['transactions'] != null) {
      transaction = <TransactionModel>[];
      json['transactions'].forEach((v) {
        transaction!.add(TransactionModel.fromJson(v));
      });
    }
  }
}
