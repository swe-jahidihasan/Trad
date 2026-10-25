import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'core/network/dio_client.dart';

import 'features/authentication/data/data_sources/authentication_data_source.dart';
import 'features/authentication/data/repositories/authentication_repository_implement.dart';
import 'features/authentication/domain/repositories/authentication_repository.dart';
import 'features/authentication/domain/usecases/authentication_usecase.dart';
import 'features/authentication/presentation/manager/controller/authentication_controller.dart';

import 'features/splash/data/data_sources/splash_data_source.dart';
import 'features/splash/data/repositories/splash_repository_implement.dart';
import 'features/splash/domain/repositories/splash_repository.dart';
import 'features/splash/domain/usecases/splash_usecase.dart';
import 'features/splash/presentation/manager/controller/splash_controller.dart';

import 'features/navbar/data/data_sources/navbar_data_source.dart';
import 'features/navbar/data/repositories/navbar_repository_implement.dart';
import 'features/navbar/domain/repositories/navbar_repository.dart';
import 'features/navbar/domain/usecases/navbar_usecase.dart';
import 'features/navbar/presentation/manager/controller/navbar_controller.dart';

import 'features/home/data/data_sources/home_data_source.dart';
import 'features/home/data/repositories/home_repository_implement.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/home_usecase.dart';
import 'features/home/presentation/manager/controller/home_controller.dart';


import 'features/membership_packages/data/data_sources/membership_packages_data_source.dart';
import 'features/membership_packages/data/repositories/membership_packages_repository_implement.dart';
import 'features/membership_packages/domain/repositories/membership_packages_repository.dart';
import 'features/membership_packages/domain/usecases/membership_packages_usecase.dart';
import 'features/membership_packages/presentation/manager/controller/membership_packages_controller.dart';

import 'features/notification/data/data_sources/notification_data_source.dart';
import 'features/notification/data/repositories/notification_repository_implement.dart';
import 'features/notification/domain/repositories/notification_repository.dart';
import 'features/notification/domain/usecases/notification_usecase.dart';
import 'features/notification/presentation/manager/controller/notification_controller.dart';

import 'features/chat/data/data_sources/chat_data_source.dart';
import 'features/chat/data/repositories/chat_repository_implement.dart';
import 'features/chat/domain/repositories/chat_repository.dart';
import 'features/chat/domain/usecases/chat_usecase.dart';
import 'features/chat/presentation/manager/controller/chat_controller.dart';

import 'features/categories/data/data_sources/categories_data_source.dart';
import 'features/categories/data/repositories/categories_repository_implement.dart';
import 'features/categories/domain/repositories/categories_repository.dart';
import 'features/categories/domain/usecases/categories_usecase.dart';
import 'features/categories/presentation/manager/controller/categories_controller.dart';

import 'features/postanad/data/data_sources/postanad_data_source.dart';
import 'features/postanad/data/repositories/postanad_repository_implement.dart';
import 'features/postanad/domain/repositories/postanad_repository.dart';
import 'features/postanad/domain/usecases/postanad_usecase.dart';
import 'features/postanad/presentation/manager/controller/postanad_controller.dart';

import 'features/profile/data/data_sources/profile_data_source.dart';
import 'features/profile/data/repositories/profile_repository_implement.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/profile_usecase.dart';
import 'features/profile/presentation/manager/controller/profile_controller.dart';

import 'features/my_membership/data/data_sources/my_membership_data_source.dart';
import 'features/my_membership/data/repositories/my_membership_repository_implement.dart';
import 'features/my_membership/domain/repositories/my_membership_repository.dart';
import 'features/my_membership/domain/usecases/my_membership_usecase.dart';
import 'features/my_membership/presentation/manager/controller/my_membership_controller.dart';

import 'features/settings/data/data_sources/settings_data_source.dart';
import 'features/settings/data/repositories/settings_repository_implement.dart';
import 'features/settings/domain/repositories/settings_repository.dart';
import 'features/settings/domain/usecases/settings_usecase.dart';
import 'features/settings/presentation/manager/controller/settings_controller.dart';

import 'features/accountinfo/data/data_sources/accountinfo_data_source.dart';
import 'features/accountinfo/data/repositories/accountinfo_repository_implement.dart';
import 'features/accountinfo/domain/repositories/accountinfo_repository.dart';
import 'features/accountinfo/domain/usecases/accountinfo_usecase.dart';
import 'features/accountinfo/presentation/manager/controller/accountinfo_controller.dart';

import 'features/language/data/data_sources/language_data_source.dart';
import 'features/language/data/repositories/language_repository_implement.dart';
import 'features/language/domain/repositories/language_repository.dart';
import 'features/language/domain/usecases/language_usecase.dart';
import 'features/language/presentation/manager/controller/language_controller.dart';

import 'features/my_products/data/data_sources/my_products_data_source.dart';
import 'features/my_products/data/repositories/my_products_repository_implement.dart';
import 'features/my_products/domain/repositories/my_products_repository.dart';
import 'features/my_products/domain/usecases/my_products_usecase.dart';
import 'features/my_products/presentation/manager/controller/my_products_controller.dart';

import 'features/swap_request/data/data_sources/swap_request_data_source.dart';
import 'features/swap_request/data/repositories/swap_request_repository_implement.dart';
import 'features/swap_request/domain/repositories/swap_request_repository.dart';
import 'features/swap_request/domain/usecases/swap_request_usecase.dart';
import 'features/swap_request/presentation/manager/controller/swap_request_controller.dart';

import 'features/my_rating/data/data_sources/my_rating_data_source.dart';
import 'features/my_rating/data/repositories/my_rating_repository_implement.dart';
import 'features/my_rating/domain/repositories/my_rating_repository.dart';
import 'features/my_rating/domain/usecases/my_rating_usecase.dart';
import 'features/my_rating/presentation/manager/controller/my_rating_controller.dart';

import 'features/help_center/data/data_sources/help_center_data_source.dart';
import 'features/help_center/data/repositories/help_center_repository_implement.dart';
import 'features/help_center/domain/repositories/help_center_repository.dart';
import 'features/help_center/domain/usecases/help_center_usecase.dart';
import 'features/help_center/presentation/manager/controller/help_center_controller.dart';

import 'features/team_and_condition/data/data_sources/team_and_condition_data_source.dart';
import 'features/team_and_condition/data/repositories/team_and_condition_repository_implement.dart';
import 'features/team_and_condition/domain/repositories/team_and_condition_repository.dart';
import 'features/team_and_condition/domain/usecases/team_and_condition_usecase.dart';
import 'features/team_and_condition/presentation/manager/controller/team_and_condition_controller.dart';

import 'features/privacy_and_policy/data/data_sources/privacy_and_policy_data_source.dart';
import 'features/privacy_and_policy/data/repositories/privacy_and_policy_repository_implement.dart';
import 'features/privacy_and_policy/domain/repositories/privacy_and_policy_repository.dart';
import 'features/privacy_and_policy/domain/usecases/privacy_and_policy_usecase.dart';
import 'features/privacy_and_policy/presentation/manager/controller/privacy_and_policy_controller.dart';

import 'features/payment/data/data_sources/payment_data_source.dart';
import 'features/payment/data/repositories/payment_repository_implement.dart';
import 'features/payment/domain/repositories/payment_repository.dart';
import 'features/payment/domain/usecases/payment_usecase.dart';
import 'features/payment/presentation/manager/controller/payment_controller.dart';




final sl = GetIt.instance;

Future<void> init() async {
  _setUpCore();
  await _setUpAuthentication();
  await _setUpSplash();
  await _setUpNavbar();
  await _setUpHome();
  await _setUpMembershipPackages();
  await _setUpNotification();
  await _setUpChat();
  await _setUpCategories();
  await _setUpPostanad();
  await _setUpProfile();
  await _setUpMyMembership();
  await _setUpSettings();
  await _setUpAccountinfo();
  await _setUpLanguage();
  await _setUpMyProducts();
  await _setUpSwapRequest();
  await _setUpMyRating();
  await _setUpHelpCenter();
  await _setUpTeamAndCondition();
  await _setUpPrivacyAndPolicy();
  await _setUpPayment();
}

Future<void> initDependencies() async => init();

// Core: Shared resources for all features
void _setUpCore() {
  sl.registerLazySingleton<DioClient>(() => DioClient());
  sl.registerLazySingleton<Dio>(() => sl<DioClient>().dio);
}

Future<void> _setUpAuthentication() async {
  // Data Sources
  sl.registerLazySingleton<AuthenticationDataSource>(
    () => AuthenticationDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => AuthenticationUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => AuthenticationController(sl()));
}

Future<void> _setUpSplash() async {
  // Data Sources
  sl.registerLazySingleton<SplashDataSource>(
    () => SplashDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<SplashRepository>(
    () => SplashRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => SplashUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => SplashController(sl()));
}

Future<void> _setUpNavbar() async {
  // Data Sources
  sl.registerLazySingleton<NavbarDataSource>(
    () => NavbarDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<NavbarRepository>(
    () => NavbarRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => NavbarUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => NavbarController());
}

Future<void> _setUpHome() async {
  // Data Sources
  sl.registerLazySingleton<HomeDataSource>(
    () => HomeDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => HomeUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => HomeController(sl()));
}


Future<void> _setUpMembershipPackages() async {
  // Data Sources
  sl.registerLazySingleton<MembershipPackagesDataSource>(
    () => MembershipPackagesDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MembershipPackagesRepository>(
    () => MembershipPackagesRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => MembershipPackagesUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => MembershipPackagesController(sl()));
}

Future<void> _setUpNotification() async {
  // Data Sources
  sl.registerLazySingleton<NotificationDataSource>(
    () => NotificationDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => NotificationUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => NotificationController(sl()));
}

Future<void> _setUpChat() async {
  // Data Sources
  sl.registerLazySingleton<ChatDataSource>(
    () => ChatDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ChatUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => ChatController(sl()));
}

Future<void> _setUpCategories() async {
  // Data Sources
  sl.registerLazySingleton<CategoriesDataSource>(
    () => CategoriesDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => CategoriesUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => CategoriesController(sl()));
}

Future<void> _setUpPostanad() async {
  // Data Sources
  sl.registerLazySingleton<PostanadDataSource>(
    () => PostanadDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<PostanadRepository>(
    () => PostanadRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => PostanadUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => PostanadController(sl()));
}

Future<void> _setUpProfile() async {
  // Data Sources
  sl.registerLazySingleton<ProfileDataSource>(
    () => ProfileDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => ProfileUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => ProfileController(sl()));
}

Future<void> _setUpMyMembership() async {
  // Data Sources
  sl.registerLazySingleton<MyMembershipDataSource>(
    () => MyMembershipDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MyMembershipRepository>(
    () => MyMembershipRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => MyMembershipUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => MyMembershipController(sl()));
}

Future<void> _setUpSettings() async {
  // Data Sources
  sl.registerLazySingleton<SettingsDataSource>(
    () => SettingsDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<SettingsRepository>(
    () => SettingsRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => SettingsUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => SettingsController(sl()));
}

Future<void> _setUpAccountinfo() async {
  // Data Sources
  sl.registerLazySingleton<AccountinfoDataSource>(
    () => AccountinfoDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<AccountinfoRepository>(
    () => AccountinfoRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => AccountinfoUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => AccountinfoController(sl()));
}

Future<void> _setUpLanguage() async {
  // Data Sources
  sl.registerLazySingleton<LanguageDataSource>(
    () => LanguageDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<LanguageRepository>(
    () => LanguageRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => LanguageUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => LanguageController(sl()));
}

Future<void> _setUpMyProducts() async {
  // Data Sources
  sl.registerLazySingleton<MyProductsDataSource>(
    () => MyProductsDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MyProductsRepository>(
    () => MyProductsRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => MyProductsUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => MyProductsController(sl()));
}

Future<void> _setUpSwapRequest() async {
  // Data Sources
  sl.registerLazySingleton<SwapRequestDataSource>(
    () => SwapRequestDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<SwapRequestRepository>(
    () => SwapRequestRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => SwapRequestUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => SwapRequestController(sl()));
}

Future<void> _setUpMyRating() async {
  // Data Sources
  sl.registerLazySingleton<MyRatingDataSource>(
    () => MyRatingDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<MyRatingRepository>(
    () => MyRatingRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => MyRatingUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => MyRatingController(sl()));
}

Future<void> _setUpHelpCenter() async {
  // Data Sources
  sl.registerLazySingleton<HelpCenterDataSource>(
    () => HelpCenterDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<HelpCenterRepository>(
    () => HelpCenterRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => HelpCenterUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => HelpCenterController(sl()));
}

Future<void> _setUpTeamAndCondition() async {
  // Data Sources
  sl.registerLazySingleton<TeamAndConditionDataSource>(
    () => TeamAndConditionDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<TeamAndConditionRepository>(
    () => TeamAndConditionRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => TeamAndConditionUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => TeamAndConditionController(sl()));
}

Future<void> _setUpPrivacyAndPolicy() async {
  // Data Sources
  sl.registerLazySingleton<PrivacyAndPolicyDataSource>(
    () => PrivacyAndPolicyDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<PrivacyAndPolicyRepository>(
    () => PrivacyAndPolicyRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => PrivacyAndPolicyUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => PrivacyAndPolicyController(sl()));
}

Future<void> _setUpPayment() async {
  // Data Sources
  sl.registerLazySingleton<PaymentDataSource>(
    () => PaymentDataSourceImplement(dio: sl()),
  );

  // Repositories
  sl.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImplement(dataSource: sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => PaymentUseCase(repository: sl()));


    // Controllers
    sl.registerFactory(() => PaymentController(sl()));
}
