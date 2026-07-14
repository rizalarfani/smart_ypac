import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/cancel_installment_model.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';

import '../../../utils/failure_utils.dart';

class CancelInstallmentUsecase {
  final BillingsRepository repository;

  CancelInstallmentUsecase({required this.repository});

  Future<Either<Failure, CancelInstallmentModel>> execute(
    String accessToken,
    int idBilling,
  ) async {
    return repository.cancelInstallment(accessToken, idBilling);
  }
}
