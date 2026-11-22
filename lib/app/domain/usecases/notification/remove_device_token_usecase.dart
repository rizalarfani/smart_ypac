import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class RemoveDeviceTokenUsecase {
  final NotificationRepository repository;

  RemoveDeviceTokenUsecase({required this.repository});

  Future<Either<Failure, NotificationActionModel>> execute({
    required String accessToken,
    required String fcmToken,
  }) {
    return repository.removeDeviceToken(
      accessToken: accessToken,
      fcmToken: fcmToken,
    );
  }
}
