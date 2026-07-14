import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class IsAlreadyExistCartUsecase {
  final CartRepository repository;

  IsAlreadyExistCartUsecase({required this.repository});

  Future<Either<Failure, bool>> execute(int id) {
    return repository.isAlreadyExistsCart(id);
  }
}
