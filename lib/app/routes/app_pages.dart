import 'package:get/get.dart';
import 'package:smart_ypac/app/modules/cart/bindings/cart_binding.dart';
import 'package:smart_ypac/app/modules/cart/views/cart_view.dart';
import 'package:smart_ypac/app/modules/login/middleware/auth_middleware.dart';
import 'package:smart_ypac/app/modules/notification/bindings/notification_binding.dart';
import 'package:smart_ypac/app/modules/notification/views/notification_view.dart';
import 'package:smart_ypac/app/modules/pdf/bindings/pdf_binding.dart';
import 'package:smart_ypac/app/modules/pdf/views/pdf_view.dart';

import '../modules/bill_list/bindings/bill_list_binding.dart';
import '../modules/bill_list/views/bill_list_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/payment_history/bindings/payment_history_binding.dart';
import '../modules/payment_history/views/payment_history_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/change_profile_view.dart';
import '../modules/transaction/bindings/transaction_binding.dart';
import '../modules/transaction/views/transaction_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const initial = Routes.login;

  static final routes = [
    GetPage(
      name: _Paths.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.profile,
      page: () => const ChangeProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
      middlewares: [AuthMiddleware()],
    ),
    GetPage(
      name: _Paths.billList,
      page: () => const BillListView(),
      binding: BillListBinding(),
    ),
    GetPage(
      name: _Paths.paymentHistory,
      page: () => const PaymentHistoryView(),
      binding: PaymentHistoryBinding(),
    ),
    GetPage(
      name: _Paths.transaction,
      page: () => const TransactionView(),
      binding: TransactionBinding(),
    ),
    GetPage(
      name: _Paths.cart,
      page: () => const CartView(),
      binding: CartBinding(),
    ),
    GetPage(
      name: _Paths.pdfView,
      page: () => const PdfView(),
      binding: PdfBinding(),
    ),
    GetPage(
      name: _Paths.notification,
      page: () => const NotificationView(),
      binding: NotificationBinding(),
    ),
  ];
}
