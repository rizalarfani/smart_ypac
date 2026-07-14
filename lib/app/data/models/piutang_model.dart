class PiutangModel {
  bool? status;
  String? message;
  DataPiutang? data;

  PiutangModel(this.status, this.message, this.data);

  PiutangModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? DataPiutang.fromJson(json['data']) : null;
  }
}

class DataPiutang {
  int? piutang;
  int? total;

  DataPiutang({this.total, this.piutang});

  DataPiutang.fromJson(Map<String, dynamic> json) {
    piutang = json['piutang'] ?? 0;
    total = json['totalTag'] ?? 0;
  }
}
