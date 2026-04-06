import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/global.dart';
import 'package:icon_assessment/core/network/cache_helper.dart';
import 'package:icon_assessment/core/network/dio_helper.dart';
import 'package:icon_assessment/core/theme/app_theme.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/features/contracts/presentation/cubit/contract_cubit.dart';
import 'package:icon_assessment/features/home/presentation/cubit/home_cubit.dart';
import 'package:icon_assessment/observer.dart';
import 'package:icon_assessment/routes/app_routes.dart';
import 'di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  ServiceLocator.init();
  DioHelper.init();
  token = CacheHelper.getData(key: 'token') ?? '';
  if (token.isNotEmpty) {
    sl<AuthCubit>().getAccount();
  }
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => sl<AuthCubit>()),
        BlocProvider(
          create: (context) => sl<HomeCubit>()
            ..getHomeData()
            ..getCertifications()
            ..getCustomers()
            ..getProducts(),
        ),
        BlocProvider(create: (context) => sl<ContractCubit>()),
      ],
      child: MaterialApp.router(
        locale: const Locale('ar'),
        supportedLocales: const [
          // Locale('en'),
          Locale('ar'),
        ],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        title: AppStrings.appName,
        theme: AppTheme.theme,
        routerConfig: AppRoutes.router,
      ),
    );
  }
}
