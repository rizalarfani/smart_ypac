import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

import '../../../data/models/billings_model.dart';
import '../../repositories/cart_repository.dart';

class AddToCartUsecase {
  final CartRepository repository;

  AddToCartUsecase({required this.repository});

  Future<Either<Failure, String>> execute(
    Billings billing,
    PaymentsModel payment,
    String userId,
  ) {
    return repository.insertToCart(billing, payment, userId);
  }
}
