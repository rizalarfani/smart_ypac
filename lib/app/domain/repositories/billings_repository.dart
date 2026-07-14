import 'package:dartz/dartz.dart';
import 'package:smart_ypac/app/data/models/cancel_installment_model.dart';
import 'package:smart_ypac/app/data/models/detail_billing_model.dart';
import 'package:smart_ypac/app/data/models/list_billings_model.dart';
import 'package:smart_ypac/app/data/models/piutang_model.dart';
import 'package:smart_ypac/app/data/models/select_installment_model.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';

abstract class BillingsRepository {
  Future<Either<Failure, ListBillingsModel>> getBillings(String accesToken);
  Future<Either<Failure, SelectInstallmentModel>> selectInstallment(
    String accessToken,
    int idBillings,
    int installmentMethod,
  );
  Future<Either<Failure, CancelInstallmentModel>> cancelInstallment(
    String accessToken,
    int idBilling,
  );
  Future<Either<Failure, DetailBillingModel>> getDetailBilling(
    String accessToken,
    int idBilling,
  );
  Future<Either<Failure, PiutangModel>> getPiutang(String accessToken);
}
