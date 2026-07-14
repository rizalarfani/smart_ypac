import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/detail_transaction_model.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetDetailTransactionUsecase {
  final TransactionRepository repository;

  GetDetailTransactionUsecase({required this.repository});

  Future<Either<Failure, DetailTransaction>> execute(
    String accessToken,
    orderId,
  ) {
    return repository.getDetailTransaction(accessToken, orderId);
  }
}
