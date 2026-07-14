import 'dart:io';

import 'package:smart_ypac/app/data/datasource/remote/billings_remote_data_source.dart';
import 'package:smart_ypac/app/data/models/cancel_installment_model.dart';
import 'package:smart_ypac/app/data/models/detail_billing_model.dart';
import 'package:smart_ypac/app/data/models/list_billings_model.dart';
import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/piutang_model.dart';
import 'package:smart_ypac/app/data/models/select_installment_model.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

import '../../utils/exception_utils.dart';

class BillingsRepositoryImp implements BillingsRepository {
  final BillingsRemoteDataSource remoteDataSource;

  BillingsRepositoryImp({required this.remoteDataSource});

  @override
  Future<Either<Failure, ListBillingsModel>> getBillings(
    String accesToken,
  ) async {
    try {
      var result = await remoteDataSource.getBillings(accesToken);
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
  Future<Either<Failure, SelectInstallmentModel>> selectInstallment(
    String accessToken,
    int idBillings,
    int installmentMethod,
  ) async {
    try {
      var result = await remoteDataSource.selectInstallment(
        accessToken,
        idBillings,
        installmentMethod,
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

  @override
  Future<Either<Failure, CancelInstallmentModel>> cancelInstallment(
    String accessToken,
    int idBilling,
  ) async {
    try {
      var result = await remoteDataSource.cancelInstallment(
        accessToken,
        idBilling,
      );
      return right(result);
    } on UnauthorizedException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } on SocketException {
      return Left(ConnectionFailure(false, 'Failed to connect to the network'));
    } on ForbiddenException catch (e) {
      return Left(AuthenticationFailure(false, e.message));
    } catch (e) {
      if (e is Exception) {
        return Left(ServerFailure(false, e.toString()));
      } else {
        return Left(ServerFailure(false, "Server Error"));
      }
    }
  }

  @override
  Future<Either<Failure, DetailBillingModel>> getDetailBilling(
    String accessToken,
    int idBilling,
  ) async {
    try {
      var result = await remoteDataSource.getDetailBilling(
        accessToken,
        idBilling,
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
  Future<Either<Failure, PiutangModel>> getPiutang(String accessToken) async {
    try {
      var result = await remoteDataSource.getPiutang(accessToken);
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
