import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartModel>>> getCarts();
  Future<Either<Failure, String>> insertToCart(
    Billings billing,
    PaymentsModel payment,
    String userId,
  );
  Future<Either<Failure, bool>> isAlreadyExistsCart(int id);
  Future<Either<Failure, int>> removeCart(int id);
  Future<Either<Failure, int>> removeCartByUser(int userId);
}
