import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_billings_model.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';

import '../../../utils/failure_utils.dart';

class GetListBillingsUsercase {
  final BillingsRepository repository;

  GetListBillingsUsercase({required this.repository});

  Future<Either<Failure, ListBillingsModel>> execute(String accessToken) async {
    return repository.getBillings(accessToken);
  }
}
