import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_history_billings_model.dart';
import 'package:smart_ypac/app/domain/repositories/history_billings_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetHistoryBillingsUsecase {
  final HistoryBillingsRepository repository;

  GetHistoryBillingsUsecase({required this.repository});

  Future<Either<Failure, ListHistoryBillingsModel>> execute(
    String accessToken,
  ) {
    return repository.getHistoryBillings(accessToken);
  }
}
