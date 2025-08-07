import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/utils/app_helpers.dart';
import 'package:kebar_restaurant/features/auth/application/login/bloc/login_bloc.dart';
import 'package:kebar_restaurant/features/auth/application/login/bloc/login_state.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/login/widgets/login_widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LoginBloc>(),
      child: const LoginView(),
    );
  }
}

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return BlocConsumer<LoginBloc, LoginState>(
      listenWhen: (previous, current) =>
          previous.isLoading != current.isLoading ||
          previous.isLoginError != current.isLoginError,
      listener: (context, state) {
        if (!state.isLoading && !state.isLoginError) {
          context.goNamed(RouteName.mainScreen);
        } else if (!state.isLoading && state.isLoginError) {
          AppHelpers.showCheckFlash(
            context,
            state.errorMessage,
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colorScheme.surface,
          body: Stack(
            children: [
              // Background gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      colorScheme.primary.withValues(alpha: 0.1),
                      colorScheme.secondary.withValues(alpha: 0.05),
                    ],
                  ),
                ),
              ),

              // Main content
              SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 40.h),

                        // Logo and Welcome message in a row
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Logo with restaurant icon
                            Container(
                              width: 80.w,
                              height: 80.w,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: colorScheme.primary
                                        .withValues(alpha: 0.1),
                                    blurRadius: 30,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                                border: Border.all(
                                  color: colorScheme.primary
                                      .withValues(alpha: 0.1),
                                  width: 2,
                                ),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Background glow
                                  Container(
                                    width: 60.w,
                                    height: 60.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: RadialGradient(
                                        colors: [
                                          colorScheme.primary
                                              .withValues(alpha: 0.1),
                                          Colors.white.withValues(alpha: 0),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Restaurant icon
                                  Icon(
                                    Icons.restaurant,
                                    color: colorScheme.primary,
                                    size: 32.sp,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 16.w),

                            // Welcome text
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Welcome Back',
                                      style: textTheme.headlineLarge?.copyWith(
                                        fontSize: 32.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 16.h),

                        // Subtitle text
                        Text(
                          'Experience exceptional dining at its finest',
                          style: textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                            color: colorScheme.secondary,
                            height: 1.5,
                          ),
                        ),

                        SizedBox(height: 40.h),

                        // Login Form
                        Container(
                          padding: EdgeInsets.all(24.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24.r),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    colorScheme.primary.withValues(alpha: 0.06),
                                blurRadius: 24,
                                offset: const Offset(0, 12),
                                spreadRadius: 0,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const LoginForm(),
                              SizedBox(height: 24.h),
                              const LoginButton(),
                              SizedBox(height: 24.h),

                              // Divider with "Or" text
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: colorScheme.secondary
                                          .withValues(alpha: 0.2),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 16.w),
                                    child: Text(
                                      'Or continue with',
                                      style: textTheme.bodyMedium?.copyWith(
                                        fontSize: 14.sp,
                                        color: colorScheme.secondary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 1,
                                      color: colorScheme.secondary
                                          .withValues(alpha: 0.2),
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: 24.h),

                              // Social login buttons
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Google login button
                                  Container(
                                    width: 56.h,
                                    height: 56.h,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: colorScheme.secondary
                                            .withValues(alpha: 0.2),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          // TODO: Implement Google sign in
                                        },
                                        borderRadius:
                                            BorderRadius.circular(28.r),
                                        child: Center(
                                          child: Icon(
                                            Icons.g_mobiledata_rounded,
                                            color: colorScheme.primary,
                                            size: 28.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(width: 24.w),

                                  // Facebook login button
                                  Container(
                                    width: 56.h,
                                    height: 56.h,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: colorScheme.secondary
                                            .withValues(alpha: 0.2),
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Material(
                                      color: Colors.transparent,
                                      child: InkWell(
                                        onTap: () {
                                          // TODO: Implement Facebook sign in
                                        },
                                        borderRadius:
                                            BorderRadius.circular(28.r),
                                        child: Center(
                                          child: Icon(
                                            Icons.facebook_rounded,
                                            color: const Color(0xFF1877F2),
                                            size: 28.sp,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 24.h),

                        // Sign up option with new styling
                        Center(
                          child: TextButton(
                            onPressed: () =>
                                context.goNamed(RouteName.registrationScreen),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.symmetric(
                                horizontal: 20.w,
                                vertical: 12.h,
                              ),
                            ),
                            child: RichText(
                              text: TextSpan(
                                text: "Don't have an account? ",
                                style: textTheme.bodyMedium?.copyWith(
                                  fontSize: 14.sp,
                                  color: colorScheme.secondary,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Sign Up',
                                    style: textTheme.bodyMedium?.copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
