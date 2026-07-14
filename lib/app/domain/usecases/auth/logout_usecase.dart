import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/logout_model.dart';
import 'package:smart_ypac/app/domain/repositories/auth_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class LogoutUsercase {
  final AuthRepository repository;

  LogoutUsercase({required this.repository});

  Future<Either<Failure, LogoutModel>> execute(String accessToken) {
    return repository.logout(accessToken);
  }
}
