import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class GetCartUsecase {
  final CartRepository repository;

  GetCartUsecase({required this.repository});

  Future<Either<Failure, List<CartModel>>> execute() {
    return repository.getCarts();
  }
}
