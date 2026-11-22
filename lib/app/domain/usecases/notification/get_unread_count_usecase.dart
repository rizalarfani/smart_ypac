import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/unread_count_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetUnreadCountUsecase {
  final NotificationRepository repository;

  GetUnreadCountUsecase({required this.repository});

  Future<Either<Failure, UnreadCountModel>> execute(String accessToken) {
    return repository.getUnreadCount(accessToken);
  }
}
