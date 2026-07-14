import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_history_billings_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class HistoryBillingsRepository {
  Future<Either<Failure, ListHistoryBillingsModel>> getHistoryBillings(
    String accessToken,
  );
  Future<Either<Failure, Uint8List>> printHistoryBilling(
    String idBilling,
    String accessToken,
  );
}
