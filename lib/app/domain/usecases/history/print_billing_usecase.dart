import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/history_billings_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class PrintHistoryBillingUsecase {
  final HistoryBillingsRepository repository;

  PrintHistoryBillingUsecase({required this.repository});

  Future<Either<Failure, Uint8List>> execute(String idBilling, accessToken) {
    return repository.printHistoryBilling(idBilling, accessToken);
  }
}
