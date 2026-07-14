import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/login_model.dart';
import 'package:smart_ypac/app/domain/repositories/auth_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class LoginUsercase {
  final AuthRepository repository;

  LoginUsercase({required this.repository});

  Future<Either<Failure, LoginModel>> execute(
    String username,
    String password,
  ) {
    return repository.login(username, password);
  }
}
