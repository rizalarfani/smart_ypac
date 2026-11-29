class UnreadCountModel {
  bool? status;
  String? message;
  int unread = 0;

  UnreadCountModel({this.status, this.message, this.unread = 0});

  UnreadCountModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    final data = json['data'];
    if (data is Map) {
      final value = data['unread'];
      unread = value is num ? value.toInt() : int.tryParse('$value') ?? 0;
    }
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'message': message,
      'data': {'unread': unread},
    };
  }
}
