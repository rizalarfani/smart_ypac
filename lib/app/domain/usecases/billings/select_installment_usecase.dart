import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/select_installment_model.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';

import '../../../utils/failure_utils.dart';

class SelectInstallmentUsecase {
  final BillingsRepository repository;

  SelectInstallmentUsecase({required this.repository});

  Future<Either<Failure, SelectInstallmentModel>> execute(
    String accessToken,
    int idBilling,
    int installmentMethod,
  ) async {
    return repository.selectInstallment(
      accessToken,
      idBilling,
      installmentMethod,
    );
  }
}
