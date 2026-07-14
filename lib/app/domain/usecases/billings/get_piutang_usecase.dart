import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/piutang_model.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';

import '../../../utils/failure_utils.dart';

class GetPiutangUsecase {
  final BillingsRepository repository;

  GetPiutangUsecase({required this.repository});

  Future<Either<Failure, PiutangModel>> execute(String accessToken) async {
    return repository.getPiutang(accessToken);
  }
}
