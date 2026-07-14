import 'package:smart_ypac/app/data/models/history_billings_model.dart';

class ListHistoryBillingsModel {
  bool? status;
  String? message;
  Data? data;

  ListHistoryBillingsModel({this.status, this.message, this.data});

  ListHistoryBillingsModel.fromJson(Map<String, dynamic> json) {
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
  List<HistoryBillings>? historyBillings;

  Data({this.historyBillings});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['history_billings'] != null) {
      historyBillings = <HistoryBillings>[];
      json['history_billings'].forEach((v) {
        historyBillings!.add(HistoryBillings.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (historyBillings != null) {
      data['history_billings'] = historyBillings!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}
