import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/datasource/remote/transaction_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/checkout_model.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/data/models/list_payment_channel_model.dart';
import 'package:smart_ypac/app/data/models/list_transaction_model.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionRemoteDataSource remoteDataSource;

  TransactionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, ListPaymentChannelModel>> getListPaymentChannel(
    String accessToken,
  ) async {
    try {
      var result = await remoteDataSource.getListPaymentChannel(accessToken);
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
  Future<Either<Failure, CheckoutModel>> checkout(
    String accessToken,
    Map<String, dynamic> data,
  ) async {
    try {
      final result = await remoteDataSource.checkout(accessToken, data);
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
  Future<Either<Failure, DetailTransaction>> getDetailTransaction(
    String accessToken,
    orderId,
  ) async {
    try {
      var result = await remoteDataSource.getDetailTransaction(
        accessToken,
        orderId,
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

  @override
  Future<Either<Failure, ListTransactionModel>> getListTransaction(
    String accessToken,
  ) async {
    try {
      var result = await remoteDataSource.getListTransaction(accessToken);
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
