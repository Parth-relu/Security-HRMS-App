import 'package:security_hrms/src/core/constants/app_routes.dart';
import 'package:security_hrms/src/core/constants/string_constant.dart';
import 'package:security_hrms/src/core/services/secure_storage_service.dart';
import 'package:security_hrms/src/locator.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/login_status_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogoutScreen extends StatefulWidget {
  const LogoutScreen({super.key});

  @override
  State<LogoutScreen> createState() => _LogoutScreenState();
}

class _LogoutScreenState extends State<LogoutScreen> {
  final secureStorageService = locator<SecureStorageService>();
  final goRouter = locator<GoRouter>();

  @override
  void initState() {
    super.initState();

    secureStorageService.delete(StringConstant.accessToken).then((value) {
      context.read<LoginStatusCubit>().setLoginStatus(false);
      goRouter.goNamed(AppRoutes.LOGIN_SCREEN_ROUTE_NAME);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
