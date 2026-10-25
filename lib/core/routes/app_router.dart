import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trade_app/core/helpers/extension/base_extension.dart';
import 'package:trade_app/core/routes/route_path.dart';
import 'package:trade_app/features/accountinfo/presentation/views/accountinfo_screen.dart';
import 'package:trade_app/features/accountinfo/presentation/views/address_screen.dart';
import 'package:trade_app/features/accountinfo/presentation/views/change_password_screen.dart';
import 'package:trade_app/features/authentication/presentation/views/forgot_password_screen.dart';
import 'package:trade_app/features/authentication/presentation/views/otp_screen.dart';
import 'package:trade_app/features/authentication/presentation/views/reset_password_screen.dart';
import 'package:trade_app/features/authentication/presentation/views/sign_in_screen.dart';
import 'package:trade_app/features/authentication/presentation/views/sign_up_screen.dart';
import 'package:trade_app/features/categories/presentation/views/categories_screen.dart';
import 'package:trade_app/features/categories/presentation/views/product_list_screen.dart';
import 'package:trade_app/features/categories/presentation/views/sub_categories_screen.dart';
import 'package:trade_app/features/chat/presentation/views/chat_list_screen.dart';
import 'package:trade_app/features/chat/presentation/views/chat_screen.dart';
import 'package:trade_app/features/help_center/presentation/views/help_center_answer_screen.dart';
import 'package:trade_app/features/help_center/presentation/views/help_center_screen.dart';
import 'package:trade_app/features/home/presentation/views/home_screen.dart';
import 'package:trade_app/features/language/presentation/views/language_screen.dart';
import 'package:trade_app/features/membership_packages/presentation/views/add_card_info_screen.dart';
import 'package:trade_app/features/membership_packages/presentation/views/membership_details_screen.dart';
import 'package:trade_app/features/membership_packages/presentation/views/membership_packages_screen.dart';
import 'package:trade_app/features/membership_packages/presentation/views/registration_screen1.dart';
import 'package:trade_app/features/membership_packages/presentation/views/registration_screen2.dart';
import 'package:trade_app/features/membership_packages/presentation/views/registration_screen3.dart';
import 'package:trade_app/features/my_membership/presentation/views/membership_tap_screen.dart';
import 'package:trade_app/features/my_membership/presentation/views/my_membership_screen.dart';
import 'package:trade_app/features/my_membership/presentation/views/total_points_earnsScreen.dart';
import 'package:trade_app/features/my_products/presentation/views/my_products_screen.dart';
import 'package:trade_app/features/my_products/presentation/views/product_details_screen.dart';
import 'package:trade_app/features/my_rating/presentation/views/my_rating_screen.dart';
import 'package:trade_app/features/navbar/presentation/views/navbar_screen.dart';
import 'package:trade_app/features/notification/presentation/views/notification_screen.dart';
import 'package:trade_app/features/payment/presentation/views/add_new_card_screen.dart';
import 'package:trade_app/features/payment/presentation/views/audio_screen.dart';
import 'package:trade_app/features/payment/presentation/views/payment_screen.dart';
import 'package:trade_app/features/postanad/presentation/views/post_edit_screen.dart';
import 'package:trade_app/features/postanad/presentation/views/post_screen.dart';
import 'package:trade_app/features/postanad/presentation/views/postanad_screen.dart';
import 'package:trade_app/features/privacy_and_policy/presentation/views/privacy_and_policy_screen.dart';
import 'package:trade_app/features/profile/presentation/views/profile_screen.dart';
import 'package:trade_app/features/settings/presentation/views/settings_screen.dart';
import 'package:trade_app/features/splash/presentation/views/splash_screen.dart';
import 'package:trade_app/features/swap_request/presentation/views/swap_history_screen.dart';
import 'package:trade_app/features/swap_request/presentation/views/swap_request_screen.dart';
import 'package:trade_app/features/team_and_condition/presentation/views/team_and_condition_screen.dart';

/// App router configuration
/// Provides centralized routing with GoRouter
class AppRouter {
  AppRouter._(); // Private constructor to prevent instantiation

  /// Create and configure the router
  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: RoutePath.splashScreen.addBasePath,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: RoutePath.splashScreen.addBasePath,
        name: RoutePath.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePath.signInScreen.addBasePath,
        name: RoutePath.signInScreen,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: RoutePath.signUpScreen.addBasePath,
        name: RoutePath.signUpScreen,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: RoutePath.forgotScreen.addBasePath,
        name: RoutePath.forgotScreen,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: RoutePath.otpScreen.addBasePath,
        name: RoutePath.otpScreen,
        builder: (context, state) =>  const OtpScreen(),
      ),
      GoRoute(
        path: RoutePath.resetPasswordScreen.addBasePath,
        name: RoutePath.resetPasswordScreen,
        builder: (context, state) =>  const ResetPasswordScreen(),
      ),
      GoRoute(
        path: RoutePath.navBar.addBasePath,
        name: RoutePath.navBar,
        builder: (context, state) =>  const NavbarScreen(),
      ),
      GoRoute(
        path: RoutePath.homeScreen.addBasePath,
        name: RoutePath.homeScreen,
        builder: (context, state) =>  const HomeScreen(),
      ),
      GoRoute(
        path: RoutePath.membershipPackagesScreen.addBasePath,
        name: RoutePath.membershipPackagesScreen,
        builder: (context, state) =>  const MembershipPackagesScreen(),
      ),
      GoRoute(
        path: RoutePath.addCardInfoScreen.addBasePath,
        name: RoutePath.addCardInfoScreen,
        builder: (context, state) =>  const AddCardInfoScreen(),
      ),
      GoRoute(
        path: RoutePath.membershipDetailsScreen.addBasePath,
        name: RoutePath.membershipDetailsScreen,
        builder: (context, state) =>  const MembershipDetailsScreen(),
      ),
      GoRoute(
        path: RoutePath.registrationScreen1.addBasePath,
        name: RoutePath.registrationScreen1,
        builder: (context, state) =>  const RegistrationScreen1(),
      ),
      GoRoute(
        path: RoutePath.registrationScreen2.addBasePath,
        name: RoutePath.registrationScreen2,
        builder: (context, state) =>  const RegistrationScreen2(),
      ),
      GoRoute(
        path: RoutePath.registrationScreen3.addBasePath,
        name: RoutePath.registrationScreen3,
        builder: (context, state) =>  const RegistrationScreen3(),
      ),
      GoRoute(
        path: RoutePath.notificationScreen.addBasePath,
        name: RoutePath.notificationScreen,
        builder: (context, state) =>  const NotificationScreen(),
      ),
      GoRoute(
        path: RoutePath.chatListScreen.addBasePath,
        name: RoutePath.chatListScreen,
        builder: (context, state) =>  const ChatListScreen(),
      ),
      GoRoute(
        path: RoutePath.chatScreen.addBasePath,
        name: RoutePath.chatScreen,
        builder: (context, state) =>  const ChatScreen(),
      ),
      GoRoute(
        path: RoutePath.categoriesScreen.addBasePath,
        name: RoutePath.categoriesScreen,
        builder: (context, state) =>  const CategoriesScreen(),
      ),
      GoRoute(
        path: RoutePath.subCategoriesScreen.addBasePath,
        name: RoutePath.subCategoriesScreen,
        builder: (context, state) =>  const SubCategoriesScreen(),
      ),
      GoRoute(
        path: RoutePath.productListScreen.addBasePath,
        name: RoutePath.productListScreen,
        builder: (context, state) =>  const ProductListScreen(),
      ),
      GoRoute(
        path: RoutePath.postAnAdScreen.addBasePath,
        name: RoutePath.postAnAdScreen,
        builder: (context, state) =>  const PostAnAdScreen(),
      ),
      GoRoute(
        path: RoutePath.postScreen.addBasePath,
        name: RoutePath.postScreen,
        builder: (context, state) =>  const PostScreen(),
      ),
      GoRoute(
        path: RoutePath.postEditScreen.addBasePath,
        name: RoutePath.postEditScreen,
        builder: (context, state) =>  const PostEditScreen(),
      ),
      GoRoute(
        path: RoutePath.profileScreen.addBasePath,
        name: RoutePath.profileScreen,
        builder: (context, state) =>  const ProfileScreen(),
      ),
      GoRoute(
        path: RoutePath.myMembershipScreen.addBasePath,
        name: RoutePath.myMembershipScreen,
        builder: (context, state) =>  const MyMembershipScreen(),
      ),
      GoRoute(
        path: RoutePath.membershipTabScreen.addBasePath,
        name: RoutePath.membershipTabScreen,
        builder: (context, state) =>  const MembershipTapScreen(),
      ),
      GoRoute(
        path: RoutePath.settingsScreen.addBasePath,
        name: RoutePath.settingsScreen,
        builder: (context, state) =>  const SettingsScreen(),
      ),
      GoRoute(
        path: RoutePath.accountInfoScreen.addBasePath,
        name: RoutePath.accountInfoScreen,
        builder: (context, state) =>  const AccountInfoScreen(),
      ),
      GoRoute(
        path: RoutePath.languageScreen.addBasePath,
        name: RoutePath.languageScreen,
        builder: (context, state) =>  const LanguageScreen(),
      ),
      GoRoute(
        path: RoutePath.changePasswordScreen.addBasePath,
        name: RoutePath.changePasswordScreen,
        builder: (context, state) =>  const ChangePasswordScreen(),
      ),
      GoRoute(
        path: RoutePath.addressScreen.addBasePath,
        name: RoutePath.addressScreen,
        builder: (context, state) =>  const AddressScreen(),
      ),
      GoRoute(
        path: RoutePath.totalPointsEarnScreen.addBasePath,
        name: RoutePath.totalPointsEarnScreen,
        builder: (context, state) =>  const TotalPointsEarnsScreen(),
      ),
      GoRoute(
        path: RoutePath.myProductsScreen.addBasePath,
        name: RoutePath.myProductsScreen,
        builder: (context, state) =>  const MyProductsScreen(),
      ),
      GoRoute(
        path: RoutePath.productDetailsScreen.addBasePath,
        name: RoutePath.productDetailsScreen,
        builder: (context, state) =>  const ProductDetailsScreen(),
      ),
      GoRoute(
        path: RoutePath.swapRequestScreen.addBasePath,
        name: RoutePath.swapRequestScreen,
        builder: (context, state) =>  const SwapRequestScreen(),
      ), GoRoute(
        path: RoutePath.swapHistoryScreen.addBasePath,
        name: RoutePath.swapHistoryScreen,
        builder: (context, state) =>  const SwapHistoryScreen(),
      ),
      GoRoute(
        path: RoutePath.myRatingScreen.addBasePath,
        name: RoutePath.myRatingScreen,
        builder: (context, state) =>  const MyRatingScreen(),
      ),
      GoRoute(
        path: RoutePath.helpCenterScreen.addBasePath,
        name: RoutePath.helpCenterScreen,
        builder: (context, state) =>  const HelpCenterScreen(),
      ),
      GoRoute(
        path: RoutePath.helpCenterAnswerScreen.addBasePath,
        name: RoutePath.helpCenterAnswerScreen,
        builder: (context, state) {
          final data = state.extra as Map<String, String>?;

          return HelpCenterAnswerScreen(
            question: data?['question'] ?? 'No Question',
            answer: data?['answer'] ?? 'No Answer',
          );
        },
      ),
      GoRoute(
        path: RoutePath.teamAndConditionScreen.addBasePath,
        name: RoutePath.teamAndConditionScreen,
        builder: (context, state) =>  const TeamAndConditionScreen(),
      ),
      GoRoute(
        path: RoutePath.privacyAndPolicyScreen.addBasePath,
        name: RoutePath.privacyAndPolicyScreen,
        builder: (context, state) =>  const PrivacyAndPolicyScreen(),
      ),
      GoRoute(
        path: RoutePath.paymentScreen.addBasePath,
        name: RoutePath.paymentScreen,
        builder: (context, state) =>  const PaymentScreen(),
      ),
      GoRoute(
        path: RoutePath.audioScreen.addBasePath,
        name: RoutePath.audioScreen,
        builder: (context, state) =>  const AudioScreen(),
      ),
      GoRoute(
        path: RoutePath.addNewCardScreen.addBasePath,
        name: RoutePath.addNewCardScreen,
        builder: (context, state) =>  const AddNewCardScreen(),
      ),

    ],
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error}'))),
  );

  /// Navigate to a route by path
  static void go(String path) {
    _router.go(path);
  }

  /// Navigate to a route by name
  static void goNamed(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    _router.goNamed(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Push a route
  static Future<T?> push<T extends Object?>(String path, {Object? extra}) {
    return _router.push<T>(path, extra: extra);
  }

  /// Push a named route
  static Future<T?> pushNamed<T extends Object?>(
    String name, {
    Map<String, String> pathParameters = const {},
    Map<String, dynamic> queryParameters = const {},
    Object? extra,
  }) {
    return _router.pushNamed<T>(
      name,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  /// Pop the current route
  static void pop<T extends Object?>([T? result]) {
    _router.pop<T>(result);
  }

  /// Check if can pop
  static bool canPop() {
    return _router.canPop();
  }
}

/// Placeholder HomePage - replace with your actual home page
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: const Center(child: Text('Home Page')),
    );
  }
}
