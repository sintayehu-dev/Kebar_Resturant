import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:kebar_restaurant/features/auth/application/splash/bloc/splash_bloc.dart';
import 'package:kebar_restaurant/features/auth/application/splash/bloc/splash_event.dart';
import 'package:kebar_restaurant/features/auth/application/splash/bloc/splash_state.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  // Using App Theme Colors
  static const Color primaryColor = AppColors.primaryOrange;
  static const Color lightColor = AppColors.lightOrange;
  static const Color darkColor = AppColors.deepBrown;
  static const Color surfaceColor = AppColors.surfaceColor;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final splashBloc = SplashBloc();
        Future.delayed(
          const Duration(milliseconds: 1500),
          () => splashBloc.add(const SplashEvent.checkUserStatus()),
        );
        return splashBloc;
      },
      child: BlocListener<SplashBloc, SplashState>(
        listener: (context, state) {
          if (!state.isLoading && !state.isError) {
            context.goNamed(state.routeName!);
          }

          if (state.isError) {
            // Handle error state
            // Show error message or retry option
          }
        },
        child: Scaffold(
          backgroundColor: surfaceColor,
          body: Stack(
            children: [
              // Background gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      primaryColor.withValues(alpha: 0.1),
                      lightColor.withValues(alpha: 0.05),
                    ],
                  ),
                ),
              ),

              // Main content
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo container with glow
                    Container(
                      width: 160.w,
                      height: 160.w,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: primaryColor.withValues(alpha: 0.2),
                            blurRadius: 30,
                            offset: const Offset(0, 10),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Background glow
                          Container(
                            width: 120.w,
                            height: 120.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  primaryColor.withValues(alpha: 0.2),
                                  Colors.white.withValues(alpha: 0),
                                ],
                              ),
                            ),
                          ),
                          // App icon
                          Icon(
                            Icons.restaurant,
                            size: 64.sp,
                            color: primaryColor,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // App name
                    Text(
                      'Kebar Restaurant',
                      style: GoogleFonts.outfit(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.bold,
                        color: darkColor,
                      ),
                    ),

                    SizedBox(height: 8.h),

                    // Loading indicator
                    SizedBox(
                      width: 40.w,
                      height: 40.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(primaryColor),
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom text
              Positioned(
                left: 0,
                right: 0,
                bottom: 48.h,
                child: Text(
                  'Experience exceptional dining at its finest',
                  style: GoogleFonts.outfit(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: lightColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
