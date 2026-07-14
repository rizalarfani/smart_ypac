import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:smart_ypac/app/data/models/cart_model.dart';
import 'package:smart_ypac/app/data/models/payment_channel_model.dart';
import 'package:smart_ypac/app/domain/usecases/cart/get_cart_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/cart/remove_cart_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/cart/remove_cart_user_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/checkout_model.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_list_payment_channel_usecase.dart';
import 'package:smart_ypac/app/routes/app_pages.dart';
import 'package:smart_ypac/app/utils/constant_utils.dart';
import 'package:smart_ypac/app/utils/failure_utils.dart';
import 'package:smart_ypac/injection.dart';

class CartController extends GetxController {
  final GetStorage box = GetStorage();

  final GetCartUsecase getCartUsecase = GetCartUsecase(repository: locator());
  final RemoveCartUsecase removeCartUsecase = RemoveCartUsecase(
    repository: locator(),
  );
  final RemoveCartUsesUsecase removeCartUsesUsecase = RemoveCartUsesUsecase(
    repository: locator(),
  );
  final GetListPaymentChannelUsecase getListPaymentChannelUsecase =
      GetListPaymentChannelUsecase(repository: locator());
  final CheckoutUsecase checkoutUsecase = CheckoutUsecase(
    repository: locator(),
  );

  final RxString? errorMessage = ''.obs;
  final RxString? errorMessageChannel = ''.obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoadingChannel = false.obs;
  final RxList<CartModel>? carts = <CartModel>[].obs;
  final RxList<PaymentChannelModel>? paymentChannels =
      <PaymentChannelModel>[].obs;
  final RxInt subTotalCart = 0.obs;
  final RxInt totalCart = 0.obs;
  final RxMap choosePaymentChannel = {}.obs;

  @override
  onInit() {
    getCarts();
    super.onInit();
  }

  getCarts() async {
    isLoading(true);
    final results = await getCartUsecase.execute();
    isLoading(false);
    results.fold(
      (failure) {
        errorMessage?.value = failure.message;
      },
      (response) {
        errorMessage?.value = '';
        subTotalCart.value = response.fold(
          0,
          (sum, item) => sum + item.nominal!,
        );
        totalCart.value = response.fold(0, (sum, item) => sum + item.nominal!);
        carts?.value = response;
      },
    );
  }

  getPaymentChannel() async {
    final String accessToken = box.read('access_token');
    isLoadingChannel(true);
    final results = await getListPaymentChannelUsecase.execute(accessToken);
    isLoadingChannel(false);
    results.fold(
      (failure) {
        errorMessageChannel?.value = failure.message;
        if (failure is AuthenticationFailure) {
          errorMessageChannel?.value = failure.message;
        } else if (failure is ConnectionFailure) {
          errorMessageChannel?.value = failure.message;
        } else if (failure is ServerFailure) {
          errorMessageChannel?.value = failure.message;
        } else if (failure is NotFoundFailure) {
          errorMessageChannel?.value = failure.message;
        } else {
          errorMessageChannel?.value = failure.message;
        }
      },
      (response) {
        if (response.status == true) {
          paymentChannels?.value = response.data?.paymentChannels ?? [];
          errorMessageChannel?.value = '';
        } else {
          errorMessageChannel?.value = response.message ?? '';
        }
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
        ConstantUtils.showToastSuccess('Berhasil Hapus keranjang');
      },
    );
  }

  checkout() async {
    if (choosePaymentChannel.isEmpty) {
      ConstantUtils.showToastDanger('Anda belum pilih metode pembayaran');
      return;
    }

    if (box.read('phone') == null || box.read('phone') == '') {
      ConstantUtils.showToastDanger('Nomor HP Harus diisi!!');
      return;
    }

    if (box.read('email') == null || box.read('email') == '') {
      ConstantUtils.showToastDanger('Email Harus diisi!!');
      return;
    }

    List<Map<String, dynamic>> itemDetails = [];
    Map<String, dynamic> customerDetail = {
      'name': box.read('full_name'),
      'email': box.read('email'),
      'phone': box.read('phone'),
    };
    carts?.forEach((item) {
      itemDetails.add({
        'amount': item.nominal,
        'qty': 1,
        'name': item.billingName,
      });
    });
    Map<String, dynamic> checkoutData = {
      'code_pay': choosePaymentChannel['code'],
      'item_detail': itemDetails,
      'customer_details': customerDetail,
      'id_byr': carts?.map((element) => element.paymentId.toString()).join('-'),
      'id_ta': carts?.map((element) => element.billingId.toString()).toList(),
      'dari': 'ypac',
    };
    final String accessToken = box.read('access_token');
    final int userId = box.read('id');
    ConstantUtils.showLoadingDialog();
    final results = await checkoutUsecase.execute(accessToken, checkoutData);
    Get.back();
    results.fold(
      (failure) {
        if (failure is AuthenticationFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ConnectionFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else if (failure is ServerFailure) {
          ConstantUtils.showToastDanger(failure.message);
        } else {
          ConstantUtils.showToastDanger(failure.message);
        }
      },
      (response) {
        if (response.status == true) {
          removeCartUsesUsecase.execute(userId);
          ConstantUtils.showToastSuccess(response.message ?? '');
          Get.offAllNamed(Routes.transaction);
        } else {
          ConstantUtils.showToastDanger(response.message ?? '');
        }
      },
    );
  }
}
