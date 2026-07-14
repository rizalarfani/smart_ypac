import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_transaction_model.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetListTransactionUsecase {
  final TransactionRepository repository;

  GetListTransactionUsecase({required this.repository});

  Future<Either<Failure, ListTransactionModel>> execute(String accessToken) {
    return repository.getListTransaction(accessToken);
  }
}
