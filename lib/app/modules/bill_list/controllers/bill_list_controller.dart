import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/data/models/payments_model.dart';
import 'package:smart_ypac/app/domain/usecases/billings/cancel_installment_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/get_detail_billing_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/select_installment_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/cart/already_exists_cart_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/cart/remove_cart_usecase.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/injection.dart';

import '../../../data/models/billings_model.dart';
import '../../../domain/usecases/billings/get_list_billing.dart';
import '../../../domain/usecases/cart/add_to_cart_usecase.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/failure_utils.dart';

class BillListController extends GetxController {
  final GetStorage box = GetStorage();

  final GetListBillingsUsercase listBillingsUsercase = GetListBillingsUsercase(
    repository: locator(),
  );
  final SelectInstallmentUsecase selectInstallmentUsecase =
      SelectInstallmentUsecase(repository: locator());
  final CancelInstallmentUsecase cancelInstallmentUsecase =
      CancelInstallmentUsecase(repository: locator());
  final GetDetailBillingUsecase getDetailBillingUsecase =
      GetDetailBillingUsecase(repository: locator());

  final IsAlreadyExistCartUsecase isAlreadyExistCartUsecase =
      IsAlreadyExistCartUsecase(repository: locator());
  final RemoveCartUsecase removeCartUsecase = RemoveCartUsecase(
    repository: locator(),
  );
  final AddToCartUsecase addToCartUsecase = AddToCartUsecase(
    repository: locator(),
  );

  final RxString? errorMessage = ''.obs;
  final RxString? errorMessageDetail = ''.obs;
  final RxBool isLoading = false.obs;
  final RxList<Billings>? listBillings = <Billings>[].obs;
  int? selectedInstallment;
  RxString userId = ''.obs;

  @override
  onInit() async {
    await getBillings();
    userId.value = box.read('id').toString();
    super.onInit();
  }

  Future<void> getBillings() async {
    String accessToken = box.read('access_token');
    isLoading(true);
    var results = await listBillingsUsercase.execute(accessToken);
    isLoading(false);
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          errorMessage?.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessage?.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessage?.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessage?.value = failure.message;
        } else {
          errorMessage?.value = failure.message;
        }
      },
      (response) {
        if (response.status!) {
          listBillings?.value = response.data?.billings ?? [];
          errorMessage?.value = '';
        } else {
          errorMessage?.value = response.message!;
        }
      },
    );
  }

  Future<void> selectInstallment(int idBilling, int installmentMethod) async {
    String accessToken = box.read('access_token');
    ConstantUtils.showLoadingDialog();
    var result = await selectInstallmentUsecase.execute(
      accessToken,
      idBilling,
      installmentMethod,
    );
    Get.back();
    result.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ConnectionFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ServerFailure) {
          ConstantUtils.showToastDanger(failure.message);
        }
      },
      (response) {
        if (response.status!) {
          ConstantUtils.showToastSuccess(response.message ?? '');
          Get.offAllNamed(Routes.home);
        } else {
          ConstantUtils.showToastDanger(response.message ?? '');
        }
      },
    );
  }

  Future<void> cancelInstallment(int idBilling) async {
    String accessToken = box.read('access_token');
    ConstantUtils.showLoadingDialog();
    var result = await cancelInstallmentUsecase.execute(accessToken, idBilling);
    Get.back();
    result.fold(
      (failure) {
        ConstantUtils.showToastDanger(failure.message);
      },
      (response) {
        if (response.status!) {
          ConstantUtils.showToastSuccess(response.message ?? '');
          Get.offAllNamed(Routes.home);
        } else {
          ConstantUtils.showToastDanger(response.message ?? '');
        }
      },
    );
  }

  Future<List<PaymentsModel>> getDetailBilling(int idBilling) async {
    List<PaymentsModel>? detailBilling;
    String accessToken = box.read('access_token');
    var results = await getDetailBillingUsecase.execute(accessToken, idBilling);
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          errorMessageDetail?.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessageDetail?.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessageDetail?.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessageDetail?.value = failure.message;
        } else {
          errorMessageDetail?.value = failure.message;
        }
      },
      (response) {
        if (response.status!) {
          detailBilling = response.data?.payments;
          errorMessageDetail?.value = '';
        } else {
          errorMessageDetail?.value = response.message ?? '';
        }
      },
    );
    return detailBilling ?? [];
  }

  Future<bool> isAlreadyExistsCart(int id, PaymentsModel payments) async {
    bool? isCartAlready;
    var resutl = await isAlreadyExistCartUsecase.execute(id);
    resutl.fold((_) {}, (response) {
      updateCart(response, payments);
      isCartAlready = response;
    });
    return isCartAlready!;
  }

  Future<void> addToCart(
    Billings billing,
    PaymentsModel payment,
    String userId,
  ) async {
    var result = await addToCartUsecase.execute(billing, payment, userId);
    result.fold(
      (failure) {
        ConstantUtils.showToastDanger(failure.message);
      },
      (response) {
        ConstantUtils.showToastSuccess(response);
      },
    );
  }

  Future<void> removeCart(int paymentId) async {
    var result = await removeCartUsecase.execute(paymentId);
    result.fold(
      (failure) {
        ConstantUtils.showToastDanger(failure.message);
      },
      (response) {
        ConstantUtils.showToastSuccess('Berhasil remove cart');
      },
    );
  }

  void updateCart(bool status, PaymentsModel payment) {
    payment.isAlreadyCart = status;
    update();
  }

  void setSelectInstallment(int select) {
    selectedInstallment = select;
    update();
  }

  Future<void> onRefresh() async {
    Future(() => getBillings());
  }
}
