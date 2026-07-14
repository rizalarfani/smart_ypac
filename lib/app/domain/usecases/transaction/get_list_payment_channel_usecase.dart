import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/list_payment_channel_model.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetListPaymentChannelUsecase {
  final TransactionRepository repository;

  GetListPaymentChannelUsecase({required this.repository});

  Future<Either<Failure, ListPaymentChannelModel>> execute(String accessToken) {
    return repository.getListPaymentChannel(accessToken);
  }
}
