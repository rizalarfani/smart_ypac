import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/detail_billing_model.dart';

import '../../../utils/failure_utils.dart';
import '../../repositories/billings_repository.dart';

class GetDetailBillingUsecase {
  final BillingsRepository repository;

  GetDetailBillingUsecase({required this.repository});

  Future<Either<Failure, DetailBillingModel>> execute(
    String accessToken,
    int idBilling,
  ) async {
    return repository.getDetailBilling(accessToken, idBilling);
  }
}
