import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:security_hrms/gen/assets.gen.dart';
import 'package:security_hrms/src/core/constants/app_routes.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';
import 'package:security_hrms/src/core/services/secure_storage_service.dart';
import 'package:security_hrms/src/locator.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/login_status_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  late AnimationController _glowController;

  @override
  void initState() {
    super.initState();
    final loginStatus = context.read<LoginStatusCubit>().state;
    // Fade-in animation
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _fadeController.forward();

    // Glow animation under logo
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    // Splash duration
    Future.delayed(const Duration(seconds: 3), _navigateBasedOnRole);
  }

  Future<void> _navigateBasedOnRole() async {
    final storage = locator<SecureStorageService>();

    locator<GoRouter>().goNamed(AppRoutes.LOGIN_SCREEN_ROUTE_NAME);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.splashBg,
      body: Center(child: Assets.images.hrmsLogo.image()),
    );
  }
}
