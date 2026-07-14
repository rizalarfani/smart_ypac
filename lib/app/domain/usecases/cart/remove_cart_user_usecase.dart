import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class RemoveCartUsesUsecase {
  final CartRepository repository;

  RemoveCartUsesUsecase({required this.repository});

  Future<Either<Failure, int>> execute(int userId) {
    return repository.removeCartByUser(userId);
  }
}
