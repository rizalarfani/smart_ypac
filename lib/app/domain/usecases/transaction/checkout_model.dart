import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/checkout_model.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class CheckoutUsecase {
  final TransactionRepository repository;

  CheckoutUsecase({required this.repository});

  Future<Either<Failure, CheckoutModel>> execute(
    String accessToken,
    Map<String, dynamic> data,
  ) {
    return repository.checkout(accessToken, data);
  }
}
