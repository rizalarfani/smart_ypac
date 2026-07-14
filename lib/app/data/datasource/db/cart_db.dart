import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:smart_ypac/app/data/models/billings_model.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseManagerCart {
  static DatabaseManagerCart? _databaseManagerCart;

  DatabaseManagerCart._instance() {
    _databaseManagerCart = this;
  }

  factory DatabaseManagerCart() =>
      _databaseManagerCart ?? DatabaseManagerCart._instance();

  Database? _db;
  static const String _table = 'cart';

  Future<Database> get database async {
    _db ??= _db = await _initDb();
    return _db!;
  }

  Future _initDb() async {
    Directory directory = await getApplicationDocumentsDirectory();
    final String path = join(directory.path, 'cart_payment.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        return await db.execute('''CREATE TABLE $_table (
          id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
          payment_id INT NOT NULL,
          billing_id INT NOT NULL,
          user_id TEXT NOT NULL,
          billing_name TEXT NOT NULL,
          installment INT NOT NULL,
          nominal INT NOT NULL
        )''');
      },
    );
  }

  Future closeDb() async {
    _db = await database;
    _db!.close();
  }

  Future<void> insertToCart(
    Billings billing,
    PaymentsModel payment,
    String userId,
  ) async {
    _db = await database;
    await _db?.insert(_table, {
      'payment_id': payment.paymentId,
      'billing_id': billing.idBilling,
      'user_id': userId.toString(),
      'billing_name': billing.nameBilling,
      'installment': payment.toPay,
      'nominal': payment.amountPaid,
    });
  }

  Future<List<CartModel>> getCarts() async {
    _db = await database;
    var results = await _db?.rawQuery("SELECT * FROM $_table");
    return results!.map((e) => CartModel.fromJson(e)).toList();
  }

  Future<bool> isAlreadyExistsCart(int idCart) async {
    _db = await database;
    var result = await _db?.rawQuery(
      'SELECT id FROM $_table WHERE payment_id = $idCart',
    );
    return result!.isNotEmpty ? true : false;
  }

  Future<int> removeCart(int id) async {
    _db = await database;
    return await _db!.delete(_table, where: 'payment_id = ?', whereArgs: [id]);
  }

  Future<int> removeCartByUserId(int userId) async {
    _db = await database;
    return await _db!.delete(_table, where: 'user_id = ?', whereArgs: [userId]);
  }
}
