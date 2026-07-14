import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/login_model.dart';
import 'package:smart_ypac/app/domain/repositories/auth_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class RefreshTokenUsecase {
  final AuthRepository repository;

  RefreshTokenUsecase({required this.repository});

  Future<Either<Failure, LoginModel>> execute(String refreshToken) {
    return repository.refreshToken(refreshToken);
  }
}
