import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/notification_action_model.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class RegisterDeviceTokenUsecase {
  final NotificationRepository repository;

  RegisterDeviceTokenUsecase({required this.repository});

  Future<Either<Failure, NotificationActionModel>> execute({
    required String accessToken,
    required String fcmToken,
    String? platform,
    String? deviceName,
  }) {
    return repository.registerDeviceToken(
      accessToken: accessToken,
      fcmToken: fcmToken,
      platform: platform,
      deviceName: deviceName,
    );
  }
}
