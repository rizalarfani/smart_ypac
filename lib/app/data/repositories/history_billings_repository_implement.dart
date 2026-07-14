import 'dart:io';
import 'dart:typed_data';

import 'package:smart_ypac/app/data/datasource/remote/history_billings_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/list_history_billings_model.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/history_billings_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

import '../../utils/exception_utils.dart';

class HistoryBillingsRepositoryImplement implements HistoryBillingsRepository {
  final HistoryBillingsRemoteDataSource remoteDataSource;

  HistoryBillingsRepositoryImplement({required this.remoteDataSource});

  @override
  Future<Either<Failure, ListHistoryBillingsModel>> getHistoryBillings(
    String accessToken,
  ) async {
    try {
      var result = await remoteDataSource.getHistoryBillings(accessToken);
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
  Future<Either<Failure, Uint8List>> printHistoryBilling(
    String idBilling,
    String accessToken,
  ) async {
    try {
      var result = await remoteDataSource.printHistoryBilling(
        idBilling,
        accessToken,
      );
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
}
