import 'package:get_it/get_it.dart';
import 'package:smart_ypac/app/data/datasource/db/cart_db.dart';
import 'package:smart_ypac/app/data/datasource/local/cart_local_data_source.dart';
import 'package:smart_ypac/app/data/datasource/remote/transaction_remote_data_source.dart';
import 'package:smart_ypac/app/data/datasource/remote/account_remote_data_source.dart';
import 'package:smart_ypac/app/data/datasource/remote/auth_remote_data_source.dart';
import 'package:smart_ypac/app/data/datasource/remote/billings_remote_data_source.dart';
import 'package:smart_ypac/app/data/datasource/remote/history_billings_remote_data_source.dart';
import 'package:smart_ypac/app/data/repositories/account_repository_impl.dart';
import 'package:smart_ypac/app/data/repositories/auth_repository_impl.dart';
import 'package:smart_ypac/app/data/repositories/billings_repository_imp.dart';
import 'package:smart_ypac/app/data/repositories/cart_repository_implement.dart';
import 'package:smart_ypac/app/data/repositories/history_billings_repository_implement.dart';
import 'package:smart_ypac/app/data/datasource/remote/notification_remote_data_source.dart';
import 'package:smart_ypac/app/data/repositories/notification_repository_impl.dart';
import 'package:smart_ypac/app/data/repositories/transaction_repository_impl.dart';
import 'package:smart_ypac/app/domain/repositories/notification_repository.dart';
import 'package:smart_ypac/app/domain/usecases/notification/get_notifications_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/get_unread_count_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/mark_notification_read_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/register_device_token_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/notification/remove_device_token_usecase.dart';
import 'package:smart_ypac/app/domain/repositories/account_repository.dart';
import 'package:smart_ypac/app/domain/repositories/auth_repository.dart';
import 'package:smart_ypac/app/domain/repositories/billings_repository.dart';
import 'package:smart_ypac/app/domain/repositories/cart_repository.dart';
import 'package:smart_ypac/app/domain/repositories/history_billings_repository.dart';
import 'package:smart_ypac/app/domain/repositories/transaction_repository.dart';
import 'package:smart_ypac/app/domain/usecases/account/change_profile_usercase.dart';
import 'package:smart_ypac/app/domain/usecases/account/get_account_user_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/auth/login_usercase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/cancel_installment_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/get_detail_billing_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/billings/get_list_billing.dart';
import 'package:smart_ypac/app/domain/usecases/billings/select_installment_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/cart/already_exists_cart_usecase.dart';
import 'package:smart_ypac/app/domain/usecases/history/get_history_billings_uscase.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_detail_transaction_usecase.dart.dart';
import 'package:smart_ypac/app/domain/usecases/transaction/get_list_transaction_usecase.dart';

final locator = GetIt.instance;

void init() {
  // Register usecase
  locator.registerLazySingleton(() => LoginUsercase(repository: locator()));

  locator.registerLazySingleton(
    () => GetAccountUserUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => ChangeProfileUsercase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetListBillingsUsercase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => SelectInstallmentUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => CancelInstallmentUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetHistoryBillingsUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetDetailBillingUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => IsAlreadyExistCartUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetListTransactionUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetDetailTransactionUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => RegisterDeviceTokenUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => RemoveDeviceTokenUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetNotificationsUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => GetUnreadCountUsecase(repository: locator()),
  );

  locator.registerLazySingleton(
    () => MarkNotificationReadUsecase(repository: locator()),
  );

  // Register Repository
  locator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: locator()),
  );

  locator.registerLazySingleton<AccountRepository>(
    () => AccountRepositoryImpl(remoteDataSource: locator()),
  );

  locator.registerLazySingleton<BillingsRepository>(
    () => BillingsRepositoryImp(remoteDataSource: locator()),
  );

  locator.registerLazySingleton<HistoryBillingsRepository>(
    () => HistoryBillingsRepositoryImplement(remoteDataSource: locator()),
  );

  locator.registerLazySingleton<CartRepository>(
    () => CartRepositoryImplement(localDataSource: locator()),
  );

  locator.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(remoteDataSource: locator()),
  );

  locator.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(remoteDataSource: locator()),
  );

  // register DataSource
  locator.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImplement(),
  );

  locator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImplement(),
  );

  locator.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImplement(),
  );

  locator.registerLazySingleton<BillingsRemoteDataSource>(
    () => BillingsRemoteDataSoruceImplement(),
  );

  locator.registerLazySingleton<HistoryBillingsRemoteDataSource>(
    () => HistoryBillingsRemoteDataSourceImp(),
  );
  locator.registerLazySingleton<TransactionRemoteDataSource>(
    () => TransactionRemoteDataSourceImplement(),
  );

  locator.registerLazySingleton<CartLocalDataSource>(
    () => CartLocalDataSourceImplement(databaseManagerCart: locator()),
  );

  locator.registerLazySingleton<DatabaseManagerCart>(
    () => DatabaseManagerCart(),
  );
}
