import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/change_profile_model.dart';
import 'package:smart_ypac/app/domain/repositories/account_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetAccountUserUsecase {
  final AccountRepository repository;

  GetAccountUserUsecase({required this.repository});

  Future<Either<Failure, UserData>> execute(String accessToken) async {
    return repository.getAccountUser(accessToken);
  }
}
