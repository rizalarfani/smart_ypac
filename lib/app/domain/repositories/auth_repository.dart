import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/login_model.dart';
import 'package:smart_ypac/app/data/models/logout_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class AuthRepository {
  Future<Either<Failure, LoginModel>> login(String username, String password);
  Future<Either<Failure, LoginModel>> refreshToken(String refreshToken);
  Future<Either<Failure, LogoutModel>> logout(String accessToken);
}
