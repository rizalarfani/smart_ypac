import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/datasource/remote/auth_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/login_model.dart';
import 'package:smart_ypac/app/data/models/logout_model.dart';
import 'package:smart_ypac/app/domain/repositories/auth_repository.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, LoginModel>> login(
    String username,
    String password,
  ) async {
    try {
      final result = await remoteDataSource.login(username, password);
      return Right(result);
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, "Server Error"));
      }
    }
  }

  @override
  Future<Either<Failure, LogoutModel>> logout(String accessToken) async {
    try {
      final result = await remoteDataSource.logout(accessToken);
      return Right(result);
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, "Server Error"));
      }
    }
  }

  @override
  Future<Either<Failure, LoginModel>> refreshToken(String refreshToken) async {
    try {
      final result = await remoteDataSource.refreshToken(refreshToken);
      return Right(result);
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, "Server Error"));
      }
    }
  }
}
