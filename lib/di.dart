// Create get it Sercvice locator
import 'package:get_it/get_it.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/features/auth/data/data_sources/auth_data_source.dart';
import 'package:icon_assessment/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:icon_assessment/features/auth/domain/repositories/auth_repository.dart';
import 'package:icon_assessment/features/auth/domain/usecases/login_usecase.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/features/contracts/data/data_sources/contracts_data_source.dart';
import 'package:icon_assessment/features/contracts/data/repositories/contracts_repository_impl.dart';
import 'package:icon_assessment/features/contracts/domain/repositories/contracts_repository.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_contract_details_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_contracts_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/get_financial_usecase.dart';
import 'package:icon_assessment/features/contracts/domain/usecases/download_disbursement_report_usecase.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/home/data/data_sources/home_data_source.dart';
import 'package:icon_assessment/features/home/data/repositories/home_repository_impl.dart';
import 'package:icon_assessment/features/home/domain/repositories/home_repository.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_certificates_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_customers_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_product_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/home_usecases.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/features/uprooting/data/data_sources/uprooting_data_source.dart';
import 'package:icon_assessment/features/uprooting/data/repositories/uprooting_repository_impl.dart';
import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_contract_uprooting_notifications_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_uprooting_notification_details_usecase.dart';
import 'package:icon_assessment/features/uprooting/domain/usecases/get_uprooting_notifications_usecase.dart';
import 'package:icon_assessment/features/uprooting/presentation/cubit/uprooting_cubit.dart';
import 'package:icon_assessment/features/shipping/data/data_sources/shipping_data_source.dart';
import 'package:icon_assessment/features/shipping/data/repositories/shipping_repository_impl.dart';
import 'package:icon_assessment/features/shipping/domain/repositories/shipping_repository.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_contract_shipping_cards_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_shipping_card_details_usecase.dart';
import 'package:icon_assessment/features/shipping/domain/usecases/get_shipping_cards_usecase.dart';
import 'package:icon_assessment/features/shipping/presentation/cubit/shipping_cubit.dart';

import 'package:icon_assessment/features/auth/domain/usecases/get_account_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/verify_activation_key_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/activate_account_usecase.dart';
import 'package:icon_assessment/features/auth/domain/usecases/logout_usecase.dart';

final sl = GetIt.instance;

// init get it
class ServiceLocator {
  static void init() {
    // Cubit register
    sl.registerFactory<AuthCubit>(
      () => AuthCubit(sl(), sl(), sl(), sl(), sl()),
    );
    sl.registerFactory<HomeCubit>(
      () => HomeCubit(
        getCertificatesUsecase: sl(),
        homeUseCase: sl(),
        getCustomersUsecase: sl(),
        getProductUsecase: sl(),
      ),
    );

    sl.registerFactory<ContractCubit>(
      () => ContractCubit(sl(), sl(), sl(), sl(), sl(), sl()),
    );

    sl.registerFactory<UprootingCubit>(
      () => UprootingCubit(
        getUprootingNotificationsUseCase: sl(),
        getContractUprootingNotificationsUseCase: sl(),
        getUprootingNotificationDetailsUseCase: sl(),
      ),
    );

    sl.registerFactory<ShippingCubit>(
      () => ShippingCubit(
        getShippingCardsUseCase: sl(),
        getContractShippingCardsUseCase: sl(),
        getShippingCardDetailsUseCase: sl(),
      ),
    );

    // DataSources
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(),
    );
    sl.registerLazySingleton<HomeDataSource>(() => HomeDataSourceImpl());
    sl.registerLazySingleton<ContractsDataSource>(
      () => ContractsDataSourceImpl(),
    );
    sl.registerLazySingleton<UprootingDataSource>(
      () => UprootingDataSourceImpl(),
    );
    sl.registerLazySingleton<ShippingDataSource>(
      () => ShippingDataSourceImpl(),
    );

    //Repositories
    sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
    sl.registerLazySingleton<HomeRepository>(() => HomeRepositoryImpl(sl()));
    sl.registerLazySingleton<ContractsRepository>(
      () => ContractsRepositoryImpl(sl()),
    );
    sl.registerLazySingleton<UprootingRepository>(
      () => UprootingRepositoryImpl(sl()),
    );
    sl.registerLazySingleton<ShippingRepository>(
      () => ShippingRepositoryImpl(sl()),
    );

    //Usecases
    sl.registerLazySingleton<GetFinancialUseCase>(
      () => GetFinancialUseCase(repository: sl()),
    );
    sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
    sl.registerLazySingleton<GetAccountUseCase>(() => GetAccountUseCase(sl()));
    sl.registerLazySingleton<VerifyActivationKeyUseCase>(
      () => VerifyActivationKeyUseCase(sl()),
    );
    sl.registerLazySingleton<ActivateAccountUseCase>(
      () => ActivateAccountUseCase(sl()),
    );
    sl.registerLazySingleton<HomeUseCase>(() => HomeUseCase(sl()));
    sl.registerLazySingleton<GetCertificatesUsecase>(
      () => GetCertificatesUsecase(homeRepository: sl()),
    );
    sl.registerLazySingleton<GetCustomersUsecase>(
      () => GetCustomersUsecase(homeRepository: sl()),
    );
    sl.registerLazySingleton<GetProductUsecase>(
      () => GetProductUsecase(homeRepository: sl()),
    );
    sl.registerLazySingleton<GetContractsUsecase>(
      () => GetContractsUsecase(sl()),
    );
    sl.registerLazySingleton<GetContractDetailsUsecase>(
      () => GetContractDetailsUsecase(sl()),
    );
    sl.registerLazySingleton<DownloadDisbursementReportUseCase>(
      () => DownloadDisbursementReportUseCase(repository: sl()),
    );
    sl.registerLazySingleton<LogoutUseCase>(() => LogoutUseCase(repository: sl()));

    sl.registerLazySingleton<GetUprootingNotificationsUseCase>(
      () => GetUprootingNotificationsUseCase(sl()),
    );
    sl.registerLazySingleton<GetContractUprootingNotificationsUseCase>(
      () => GetContractUprootingNotificationsUseCase(sl()),
    );
    sl.registerLazySingleton<GetUprootingNotificationDetailsUseCase>(
      () => GetUprootingNotificationDetailsUseCase(sl()),
    );

    sl.registerLazySingleton<GetShippingCardsUseCase>(
      () => GetShippingCardsUseCase(sl()),
    );
    sl.registerLazySingleton<GetContractShippingCardsUseCase>(
      () => GetContractShippingCardsUseCase(sl()),
    );
    sl.registerLazySingleton<GetShippingCardDetailsUseCase>(
      () => GetShippingCardDetailsUseCase(sl()),
    );

    //Helper
    sl.registerLazySingleton<DioHelper>(() => DioHelper());
  }
}
