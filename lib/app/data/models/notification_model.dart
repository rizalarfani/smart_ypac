class NotificationModel {
  int? id;
  String? type;
  String? title;
  String? body;

  /// Data tambahan (mis. `order_id`). Selalu Map, kosong bila backend
  /// mengirim `{}`, `[]`, atau null.
  Map<String, dynamic> data = {};
  bool isRead = false;
  String? readAt;

  /// Waktu server (WIB, tanpa offset), format `yyyy-MM-dd HH:mm:ss`.
  String? createdAt;

  NotificationModel({
    this.id,
    this.type,
    this.title,
    this.body,
    Map<String, dynamic>? data,
    this.isRead = false,
    this.readAt,
    this.createdAt,
  }) : data = data ?? {};

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    type = json['type']?.toString();
    title = json['title']?.toString();
    body = json['body']?.toString();
    final rawData = json['data'];
    data = rawData is Map ? Map<String, dynamic>.from(rawData) : {};
    isRead = _toInt(json['is_read']) == 1 || json['is_read'] == true;
    readAt = json['read_at']?.toString();
    createdAt = json['created_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'type': type,
      'title': title,
      'body': body,
      'data': data,
      'is_read': isRead ? 1 : 0,
      'read_at': readAt,
      'created_at': createdAt,
    };
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
