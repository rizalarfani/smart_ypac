import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/datasource/remote/notification_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/list_notification_model.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/data/models/unread_count_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource remoteDataSource;

  NotificationRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, NotificationActionModel>> registerDeviceToken({
    required String accessToken,
    required String fcmToken,
    String? platform,
    String? deviceName,
  }) {
    return _guard(
      () => remoteDataSource.registerDeviceToken(
        accessToken: accessToken,
        fcmToken: fcmToken,
        platform: platform,
        deviceName: deviceName,
      ),
    );
  }

  @override
  Future<Either<Failure, NotificationActionModel>> removeDeviceToken({
    required String accessToken,
    required String fcmToken,
  }) {
    return _guard(
      () => remoteDataSource.removeDeviceToken(
        accessToken: accessToken,
        fcmToken: fcmToken,
      ),
    );
  }

  @override
  Future<Either<Failure, ListNotificationModel>> getNotifications({
    required String accessToken,
    int page = 1,
    int limit = 20,
    bool unreadOnly = false,
  }) {
    return _guard(
      () => remoteDataSource.getNotifications(
        accessToken: accessToken,
        page: page,
        limit: limit,
        unreadOnly: unreadOnly,
      ),
    );
  }

  @override
  Future<Either<Failure, UnreadCountModel>> getUnreadCount(
    String accessToken,
  ) {
    return _guard(() => remoteDataSource.getUnreadCount(accessToken));
  }

  @override
  Future<Either<Failure, NotificationActionModel>> markAsRead({
    required String accessToken,
    int? id,
    bool all = false,
  }) {
    return _guard(
      () => remoteDataSource.markAsRead(
        accessToken: accessToken,
        id: id,
        all: all,
      ),
    );
  }

  /// Pemetaan exception ke [Failure], sama dengan repository lain di proyek.
  Future<Either<Failure, T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Right(await request());
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(false, e.message));
    } on BadRequestException catch (e) {
      return Left(ServerFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, 'Server Error'));
      }
    }
  }
}
