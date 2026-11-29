import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_notification_model.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/data/models/unread_count_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class NotificationRepository {
  Future<Either<Failure, NotificationActionModel>> registerDeviceToken({
    required String accessToken,
    required String fcmToken,
    String? platform,
    String? deviceName,
  });

  Future<Either<Failure, NotificationActionModel>> removeDeviceToken({
    required String accessToken,
    required String fcmToken,
  });

  Future<Either<Failure, ListNotificationModel>> getNotifications({
    required String accessToken,
    int page = 1,
    int limit = 20,
    bool unreadOnly = false,
  });

  Future<Either<Failure, UnreadCountModel>> getUnreadCount(String accessToken);

  Future<Either<Failure, NotificationActionModel>> markAsRead({
    required String accessToken,
    int? id,
    bool all = false,
  });
}
