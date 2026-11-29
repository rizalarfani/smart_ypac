import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class MarkNotificationReadUsecase {
  final NotificationRepository repository;

  MarkNotificationReadUsecase({required this.repository});

  /// Berikan [id] untuk satu notifikasi, atau [all] = true untuk semuanya.
  Future<Either<Failure, NotificationActionModel>> execute({
    required String accessToken,
    int? id,
    bool all = false,
  }) {
    return repository.markAsRead(accessToken: accessToken, id: id, all: all);
  }
}
