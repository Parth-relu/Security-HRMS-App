import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:security_hrms/gen/assets.gen.dart';
import 'package:security_hrms/src/core/common/widgets/custom_toast.dart';
import 'package:security_hrms/src/core/constants/app_routes.dart';
import 'package:security_hrms/src/core/constants/color_constant.dart';
import 'package:security_hrms/src/core/constants/string_constant.dart';
import 'package:security_hrms/src/core/services/secure_storage_service.dart';
import 'package:security_hrms/src/modules/auth/presentation/cubits/login_status_cubit.dart';
import 'package:security_hrms/src/locator.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController guardIdCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();
  bool isButtonEnabled = false;
  bool _isPasswordVisible = false;

  void onLogin() {
    // Validate Guard ID
    if (guardIdCtrl.text.isEmpty) {
      context.showToast("Please enter Guard ID");
      return;
    }

    if (guardIdCtrl.text.length < 8) {
      context.showToast("Guard ID must be at least 8 digits");
      return;
    }

    // Validate Password
    if (passwordCtrl.text.isEmpty) {
      context.showToast("Please enter password");
      return;
    }

    if (passwordCtrl.text.length < 6) {
      context.showToast("Password must be at least 6 characters");
      return;
    }

    // If all validations pass, proceed with login
    context.showToast("Login Successful! Welcome Guard 🛡️");

    BlocProvider.of<LoginStatusCubit>(context).setLoginStatus(true);
    locator<SecureStorageService>().write(
      StringConstant.accessToken,
      "guard_token",
    );

    locator<GoRouter>().goNamed(AppRoutes.DASHBOARD_SCREEN_ROUTE_NAME);
  }

  @override
  void dispose() {
    guardIdCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  // ==============================================================
  // UI
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstant.securityDarkBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // Shield Icon
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: ColorConstant.white,
                  shape: BoxShape.circle,
                ),
                child: Assets.images.hrmsLogo.image(),
              ),

              const SizedBox(height: 32),

              // Title
              Text(
                "GUARD LOGIN",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2.0,
                ),
              ),

              const SizedBox(height: 8),

              // Subtitle
              Text(
                "Secure Patrol Access Portal",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),

              const SizedBox(height: 48),

              // Login Form
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: ColorConstant.darkCard,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    // Guard ID Field
                    TextFormField(
                      controller: guardIdCtrl,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Enter 8-digit ID",
                        hintStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                        labelText: "GUARD ID NUMBER",
                        labelStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                        prefixIcon: const Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                        counterText: '',
                        filled: true,
                        fillColor: ColorConstant.inputFieldDark,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.length < 8) {
                          return 'Guard ID must be at least 8 digits';
                        }
                        return null;
                      },

                      onChanged: (value) {
                        setState(() {
                          isButtonEnabled =
                              guardIdCtrl.text.length >= 8 &&
                              passwordCtrl.text.isNotEmpty;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    // Password Field
                    TextField(
                      controller: passwordCtrl,
                      style: const TextStyle(color: Colors.white),
                      obscureText: !_isPasswordVisible,
                      decoration: InputDecoration(
                        hintText: "••••••••",
                        hintStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                        labelText: "SECURE PASSWORD",
                        labelStyle: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                        prefixIcon: const Icon(Icons.lock, color: Colors.white),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _isPasswordVisible
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                          onPressed: () {
                            setState(() {
                              _isPasswordVisible = !_isPasswordVisible;
                            });
                          },
                        ),
                        filled: true,
                        fillColor: ColorConstant.inputFieldDark,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          isButtonEnabled =
                              guardIdCtrl.text.length >= 8 &&
                              passwordCtrl.text.isNotEmpty;
                        });
                      },
                    ),

                    const SizedBox(height: 32),

                    // Login Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: onLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorConstant.primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "LOGIN TO TERMINAL",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Forgot Credentials Link
                    TextButton(
                      onPressed: () {
                        // Handle forgot credentials
                      },
                      child: Text(
                        "Forgot Security Credentials?",
                        style: TextStyle(
                          color: ColorConstant.primaryColor,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // End-to-End Encrypted
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.security,
                    size: 16,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "END-TO-END ENCRYPTED",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5),
                      fontSize: 12,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
