import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:http/http.dart' show Client, Response;
import 'package:smart_ypac/app/data/models/list_notification_model.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/data/models/unread_count_model.dart';

import '../../../utils/constant_utils.dart';
import '../../../utils/exception_utils.dart';

abstract class NotificationRemoteDataSource {
  Future<NotificationActionModel> registerDeviceToken({
    required String accessToken,
    required String fcmToken,
    String? platform,
    String? deviceName,
  });

  Future<NotificationActionModel> removeDeviceToken({
    required String accessToken,
    required String fcmToken,
  });

  Future<ListNotificationModel> getNotifications({
    required String accessToken,
    int page = 1,
    int limit = 20,
    bool unreadOnly = false,
  });

  Future<UnreadCountModel> getUnreadCount(String accessToken);

  /// Tandai satu notifikasi (`id`) atau semuanya (`all = true`) sebagai dibaca.
  Future<NotificationActionModel> markAsRead({
    required String accessToken,
    int? id,
    bool all = false,
  });
}

class NotificationRemoteDataSourceImplement
    implements NotificationRemoteDataSource {
  Client client = http.Client();

  Map<String, String> _headers(String accessToken) {
    ConstantUtils.headers['Content-Type'] = 'application/json';
    ConstantUtils.headers['Authorization'] = 'Bearer $accessToken';
    return ConstantUtils.headers;
  }

  @override
  Future<NotificationActionModel> registerDeviceToken({
    required String accessToken,
    required String fcmToken,
    String? platform,
    String? deviceName,
  }) async {
    final url = Uri.parse('${ConstantUtils.baseUrl}/device-token');
    final body = <String, dynamic>{
      'fcm_token': fcmToken,
      'platform': ?platform,
      'device_name': ?deviceName,
    };
    final response = await client.post(
      url,
      headers: _headers(accessToken),
      body: jsonEncode(body),
    );
    return _parseAction(response);
  }

  @override
  Future<NotificationActionModel> removeDeviceToken({
    required String accessToken,
    required String fcmToken,
  }) async {
    final url = Uri.parse('${ConstantUtils.baseUrl}/device-token');
    final response = await client.delete(
      url,
      headers: _headers(accessToken),
      body: jsonEncode({'fcm_token': fcmToken}),
    );
    return _parseAction(response);
  }

  @override
  Future<ListNotificationModel> getNotifications({
    required String accessToken,
    int page = 1,
    int limit = 20,
    bool unreadOnly = false,
  }) async {
    final url = Uri.parse('${ConstantUtils.baseUrl}/notifications').replace(
      queryParameters: {
        'page': '$page',
        'limit': '$limit',
        if (unreadOnly) 'unread_only': '1',
      },
    );
    final response = await client.get(url, headers: _headers(accessToken));
    if (response.statusCode == 200) {
      return ListNotificationModel.fromJson(jsonDecode(response.body));
    }
    throw _errorFrom(response);
  }

  @override
  Future<UnreadCountModel> getUnreadCount(String accessToken) async {
    final url = Uri.parse('${ConstantUtils.baseUrl}/notifications/unread-count');
    final response = await client.get(url, headers: _headers(accessToken));
    if (response.statusCode == 200) {
      return UnreadCountModel.fromJson(jsonDecode(response.body));
    }
    throw _errorFrom(response);
  }

  @override
  Future<NotificationActionModel> markAsRead({
    required String accessToken,
    int? id,
    bool all = false,
  }) async {
    final url = Uri.parse('${ConstantUtils.baseUrl}/notifications/read');
    final body = <String, dynamic>{
      if (all) 'all': 1 else 'id': ?id,
    };
    final response = await client.post(
      url,
      headers: _headers(accessToken),
      body: jsonEncode(body),
    );
    return _parseAction(response);
  }

  NotificationActionModel _parseAction(Response response) {
    if (response.statusCode == 200) {
      return NotificationActionModel.fromJson(jsonDecode(response.body));
    }
    throw _errorFrom(response);
  }

  /// Memetakan respons non-200 ke exception yang sudah dipakai di proyek.
  Exception _errorFrom(Response response) {
    final message = _messageOf(response);
    switch (response.statusCode) {
      case 400:
        return BadRequestException(message: message);
      case 401:
        return UnauthorizedException(message: message);
      case 404:
        return NotFoundException(message: message);
      default:
        return Exception(response.body);
    }
  }

  String _messageOf(Response response) {
    try {
      final decoded = jsonDecode(response.body);
      if (decoded is Map && decoded['message'] != null) {
        return decoded['message'].toString();
      }
    } catch (_) {}
    return response.body;
  }
}
