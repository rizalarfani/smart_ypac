import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/checkout_model.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/data/models/list_payment_channel_model.dart';
import 'package:smart_ypac/app/data/models/list_transaction_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class TransactionRepository {
  Future<Either<Failure, ListPaymentChannelModel>> getListPaymentChannel(
    String accessToken,
  );
  Future<Either<Failure, ListTransactionModel>> getListTransaction(
    String accessToken,
  );
  Future<Either<Failure, CheckoutModel>> checkout(
    String accessToken,
    Map<String, dynamic> data,
  );
  Future<Either<Failure, DetailTransaction>> getDetailTransaction(
    String accessToken,
    orderId,
  );
}
