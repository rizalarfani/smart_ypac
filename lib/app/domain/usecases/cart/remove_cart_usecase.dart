import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class RemoveCartUsecase {
  final CartRepository repository;

  RemoveCartUsecase({required this.repository});

  Future<Either<Failure, int>> execute(int id) {
    return repository.removeCart(id);
  }
}
