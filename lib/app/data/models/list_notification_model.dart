import 'package:smart_ypac/app/data/models/notification_model.dart';

class ListNotificationModel {
  bool? status;
  String? message;
  ListNotificationData? data;

  ListNotificationModel({this.status, this.message, this.data});

  ListNotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] is Map<String, dynamic>
        ? ListNotificationData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'status': status,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ListNotificationData {
  List<NotificationModel> notifications = [];
  NotificationPagination? pagination;

  ListNotificationData({this.notifications = const [], this.pagination});

  ListNotificationData.fromJson(Map<String, dynamic> json) {
    final raw = json['notifications'];
    if (raw is List) {
      notifications = raw
          .whereType<Map>()
          .map((v) => NotificationModel.fromJson(Map<String, dynamic>.from(v)))
          .toList();
    }
    pagination = json['pagination'] is Map<String, dynamic>
        ? NotificationPagination.fromJson(json['pagination'])
        : null;
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'notifications': notifications.map((v) => v.toJson()).toList(),
      'pagination': pagination?.toJson(),
    };
  }
}

class NotificationPagination {
  int page = 1;
  int limit = 20;
  int total = 0;
  int totalPages = 0;

  NotificationPagination({
    this.page = 1,
    this.limit = 20,
    this.total = 0,
    this.totalPages = 0,
  });

  NotificationPagination.fromJson(Map<String, dynamic> json) {
    page = _toInt(json['page']) ?? 1;
    limit = _toInt(json['limit']) ?? 20;
    total = _toInt(json['total']) ?? 0;
    totalPages = _toInt(json['total_pages']) ?? 0;
  }

  /// Masih ada halaman berikutnya untuk dimuat (infinite scroll).
  bool get hasMore => page < totalPages;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'page': page,
      'limit': limit,
      'total': total,
      'total_pages': totalPages,
    };
  }

  static int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
