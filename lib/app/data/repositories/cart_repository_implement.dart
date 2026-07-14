import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/datasource/local/cart_local_data_source.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/utils/exception_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

class CartRepositoryImplement implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImplement({required this.localDataSource});

  @override
  Future<Either<Failure, List<CartModel>>> getCarts() async {
    try {
      var result = await localDataSource.getCarts();
      return right(result);
    } on DatabaseException catch (e) {
      throw Left(e.message);
    }
  }

  @override
  Future<Either<Failure, String>> insertToCart(
    Billings billing,
    PaymentsModel payment,
    String userId,
  ) async {
    try {
      var result = await localDataSource.insertToCart(billing, payment, userId);
      return right(result);
    } on DatabaseException catch (e) {
      throw Left(e.message);
    }
  }

  @override
  Future<Either<Failure, bool>> isAlreadyExistsCart(int id) async {
    try {
      var result = await localDataSource.isAlreadyExistsCart(id);
      return right(result);
    } on DatabaseException catch (e) {
      throw Left(e.message);
    }
  }

  @override
  Future<Either<Failure, int>> removeCart(int id) async {
    try {
      var result = await localDataSource.removeCart(id);
      return right(result);
    } on DatabaseException catch (e) {
      throw Left(e.message);
    }
  }

  @override
  Future<Either<Failure, int>> removeCartByUser(int userId) async {
    try {
      var result = await localDataSource.removeCartByUser(userId);
      return right(result);
    } on DatabaseException catch (e) {
      throw Left(e.message);
    }
  }
}
