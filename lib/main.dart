
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:security_hrms/src/core/common/widgets/app_theme.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';
import 'package:security_hrms/src/core/constants/string_constant.dart';
import 'package:security_hrms/src/core/services/api_service.dart';
import 'package:security_hrms/src/core/services/secure_storage_service.dart';
import 'package:security_hrms/src/locator.dart';
import 'package:security_hrms/src/modules/auth/data/repo/auth_repo.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/login_status_cubit.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/theme_cubit.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

final location = tz.getLocation('Asia/Kolkata'); // or your timezone

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: ColorConstant.primaryColor,

      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  );
  // await Firebase.initializeApp();
  tz.initializeTimeZones();

  setupLocator();
  final isAccessTokenExists = await locator<SecureStorageService>().containsKey(
    StringConstant.accessToken,
  );
  final loginStatusCubit = LoginStatusCubit();
  if (isAccessTokenExists) {
    loginStatusCubit.setLoginStatus(true);
  }
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (context) => Authrepo(locator<ApiService>()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => loginStatusCubit),
          BlocProvider(create: (_) => ThemeCubit()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, mode) {
        return MaterialApp.router(
          scaffoldMessengerKey: locator<GlobalKey<ScaffoldMessengerState>>(),
          routerConfig: locator<GoRouter>(),
          debugShowCheckedModeBanner: false,
          title: StringConstant.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
        );
      },
    );
  }
}
