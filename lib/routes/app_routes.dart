import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/global.dart';
import 'package:icon_assessment/features/auth/presentation/screens/login_screen.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/contracts.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/contact_details_screen.dart';
import 'package:icon_assessment/features/contracts_data/screens/contracts_data_screen.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/shippings_screen.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/shipping_details.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/uprooting_details.dart';
import 'package:icon_assessment/features/uprooting/presentation/screens/uprooting_screen.dart';
import 'package:icon_assessment/features/home/presentation/screens/home_layout.dart';
import 'package:icon_assessment/features/home/presentation/screens/home_screen.dart';
import 'package:icon_assessment/features/auth/presentation/screens/create_account_screen.dart';

class RoutesNames {
  static const String home = '/home';
  static const String login = '/login';
  static const String signUp = '/sign_up';
  static const String createUsername = '/create_username';
  static const String homeLayout = '/home_layout';
  static const String contractsScreen = '/contracts_data';
  static const String contractScreen = '/contract';
  static const String shippingsScreen = '/shippings';
  static const String shippingsDetails = '/shippings_details';
  static const String uprootingScreen = '/uprooting';
  static const String uprootingDetails = '/uprooting_details';
  static const String contactDetailsScreen = '/contact_details';
}

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: token != '' ? RoutesNames.homeLayout : RoutesNames.login,
    routes: [
      GoRoute(
        name: RoutesNames.login,
        path: RoutesNames.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: RoutesNames.signUp,
        path: '${RoutesNames.signUp}/:key',
        builder: (context, state) => CreateAccountScreen(
          activationKey: state.pathParameters['key']!,
        ),
      ),
      GoRoute(
        name: RoutesNames.home,
        path: RoutesNames.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        name: RoutesNames.homeLayout,
        path: RoutesNames.homeLayout,
        builder: (context, state) => const HomeLayout(),
      ),
      GoRoute(
        name: RoutesNames.contractsScreen,
        path: RoutesNames.contractsScreen,
        builder: (context, state) => const ContractsDataScreen(),
      ),
      GoRoute(
        name: RoutesNames.contractScreen,
        path: RoutesNames.contractScreen,
        builder: (context, state) => const ContractsScreen(),
      ),
      GoRoute(
        name: RoutesNames.shippingsScreen,
        path: RoutesNames.shippingsScreen,
        builder: (context, state) => const ShippingsScreen(),
      ),
      GoRoute(
        name: RoutesNames.shippingsDetails,
        path: '${RoutesNames.shippingsDetails}/:id',
        builder: (context, state) => ShippingDetailsScreen(
          id: int.parse(state.pathParameters['id']!),
        ),
      ),
      GoRoute(
        name: RoutesNames.uprootingScreen,
        path: RoutesNames.uprootingScreen,
        builder: (context, state) => const UprootingScreen(),
      ),
      GoRoute(
        name: RoutesNames.contactDetailsScreen,
        path: '${RoutesNames.contactDetailsScreen}/:id',
        builder: (context, state) =>
            ContactDetailsScreen(id: int.parse(state.pathParameters['id']!)),
      ),
      GoRoute(
        name: RoutesNames.uprootingDetails,
        path: '${RoutesNames.uprootingDetails}/:contractId/:id',
        builder: (context, state) => UprootingDetails(
          contractId: int.parse(state.pathParameters['contractId']!),
          id: int.parse(state.pathParameters['id']!),
        ),
      ),
    ],
  );
}
