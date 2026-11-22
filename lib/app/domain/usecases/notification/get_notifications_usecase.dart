import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_notification_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetNotificationsUsecase {
  final NotificationRepository repository;

  GetNotificationsUsecase({required this.repository});

  Future<Either<Failure, ListNotificationModel>> execute({
    required String accessToken,
    int page = 1,
    int limit = 20,
    bool unreadOnly = false,
  }) {
    return repository.getNotifications(
      accessToken: accessToken,
      page: page,
      limit: limit,
      unreadOnly: unreadOnly,
    );
  }
}
