import 'dart:io';

import 'package:smart_ypac/app/data/datasource/remote/account_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/account_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

import '../../utils/exception_utils.dart';

class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource remoteDataSource;

  AccountRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserData>> getAccountUser(String accessToken) async {
    try {
      var result = await remoteDataSource.getAccountUser(accessToken);
      return right(result);
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } on NotFoundException catch (e) {
      return Left(NotFoundFailure(false, e.message));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, "Server Error"));
      }
    }
  }

  @override
  Future<Either<Failure, ChangeProfileModel>> changeProfile(
    String accessToken,
    String email,
    String fullName,
    String dateBirth,
    String placeBirth,
    String address,
    String phone,
    File? imageProfile,
  ) async {
    try {
      var result = await remoteDataSource.changeProfile(
        accessToken,
        email,
        fullName,
        dateBirth,
        placeBirth,
        address,
        phone,
        imageProfile,
      );
      return right(result);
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
