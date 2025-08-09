import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/utils/local_storage.dart';
import 'package:kebar_restaurant/core/theme/app_colors.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Using App Theme Colors
  static const Color primaryColor = AppColors.primaryOrange;
  static const Color lightColor = AppColors.lightOrange;
  static const Color darkColor = AppColors.deepBrown;
  static const Color surfaceColor = AppColors.surfaceColor;

  final List<OnboardingItem> _items = [
    OnboardingItem(
      title: 'Track Your Mood',
      description:
          'Log your daily emotions and track how you feel over time with our intuitive mood tracking system.',
      icon: Icons.mood,
    ),
    OnboardingItem(
      title: 'Understand Patterns',
      description:
          'Discover patterns in your emotional well-being and gain insights into what affects your mood.',
      icon: Icons.insights,
    ),
    OnboardingItem(
      title: 'Journal Your Thoughts',
      description:
          'Write down your thoughts and feelings, and keep track of your emotional journey.',
      icon: Icons.edit_note,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceColor,
      body: SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: EdgeInsets.all(24.w),
                child: TextButton(
                  onPressed: () => _onFinish(context),
                  child: Text(
                    'Skip',
                    style: GoogleFonts.outfit(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
            ),

            // Page view
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _items.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return _buildPage(context, item);
                },
              ),
            ),

            // Page indicator
            Padding(
              padding: EdgeInsets.symmetric(vertical: 32.h),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _items.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: primaryColor,
                  dotColor: lightColor.withValues(alpha: 0.3),
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 6,
                  expansionFactor: 3,
                ),
              ),
            ),

            // Bottom buttons
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back button (hidden on first page)
                  _currentPage > 0
                      ? TextButton(
                          onPressed: () {
                            _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Text(
                            'Back',
                            style: GoogleFonts.outfit(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: primaryColor,
                            ),
                          ),
                        )
                      : SizedBox(width: 80.w),

                  // Next/Finish button
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          primaryColor,
                          lightColor,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                                              boxShadow: [
                          BoxShadow(
                            color: primaryColor.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _items.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          _onFinish(context);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                            horizontal: 32.w, vertical: 16.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        _currentPage < _items.length - 1
                            ? 'Next'
                            : 'Get Started',
                        style: GoogleFonts.outfit(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, OnboardingItem item) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon Illustration
          Expanded(
            flex: 3,
            child: Container(
              padding: EdgeInsets.all(16.w),
              child: Container(
                width: 160.w,
                height: 160.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                                                  color: primaryColor.withValues(alpha: 0.1),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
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
                            primaryColor.withValues(alpha: 0.1),
                            Colors.white.withValues(alpha: 0),
                          ],
                        ),
                      ),
                    ),
                    Icon(
                      item.icon,
                      size: 64.sp,
                      color: primaryColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
          SizedBox(height: 32.h),

          // Title
                      Text(
              item.title,
              style: GoogleFonts.outfit(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                color: darkColor,
              ),
              textAlign: TextAlign.center,
            ),
          SizedBox(height: 16.h),

          // Description
                      Text(
              item.description,
              style: GoogleFonts.outfit(
                fontSize: 16.sp,
                color: lightColor,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          SizedBox(height: 32.h),
        ],
      ),
    );
  }

  Future<void> _onFinish(BuildContext context) async {
    await LocalStorage.ensureInitialized();
    await LocalStorage.instance.setIsDoneOnboarding(true);
    // Navigate to login after onboarding
    context.goNamed(RouteName.login);
  }
}

class OnboardingItem {
  final String title;
  final String description;
  final IconData icon;

  OnboardingItem({
    required this.title,
    required this.description,
    required this.icon,
  });
}
