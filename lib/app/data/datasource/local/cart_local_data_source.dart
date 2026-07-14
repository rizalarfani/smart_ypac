import 'package:smart_ypac/app/data/datasource/db/cart_db.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';

import '../../../utils/exception_utils.dart';

abstract class CartLocalDataSource {
  Future<List<CartModel>> getCarts();
  Future<String> insertToCart(
    Billings billings,
    PaymentsModel payment,
    String userId,
  );
  Future<bool> isAlreadyExistsCart(int id);
  Future<int> removeCart(int id);
  Future<int> removeCartByUser(int userId);
}

class CartLocalDataSourceImplement implements CartLocalDataSource {
  final DatabaseManagerCart databaseManagerCart;

  CartLocalDataSourceImplement({required this.databaseManagerCart});

  @override
  Future<String> insertToCart(
    Billings billings,
    PaymentsModel payment,
    String userId,
  ) async {
    try {
      await databaseManagerCart.insertToCart(billings, payment, userId);
      return 'added to cart';
    } catch (e) {
      throw DatabaseException(message: e.toString());
    }
  }

  @override
  Future<bool> isAlreadyExistsCart(int id) async {
    try {
      return await databaseManagerCart.isAlreadyExistsCart(id);
    } catch (e) {
      throw DatabaseException(message: e.toString());
    }
  }

  @override
  Future<int> removeCart(int id) async {
    try {
      return await databaseManagerCart.removeCart(id);
    } catch (e) {
      throw DatabaseException(message: e.toString());
    }
  }

  @override
  Future<List<CartModel>> getCarts() async {
    try {
      return await databaseManagerCart.getCarts();
    } catch (e) {
      throw DatabaseException(message: e.toString());
    }
  }

  @override
  Future<int> removeCartByUser(int userId) async {
    try {
      return await databaseManagerCart.removeCartByUserId(userId);
    } catch (e) {
      throw DatabaseException(message: e.toString());
    }
  }
}
