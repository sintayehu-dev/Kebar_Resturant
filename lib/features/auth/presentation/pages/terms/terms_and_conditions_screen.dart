import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  // Brand Colors - Modern Mood Theme
  static const Color primaryIndigo = Color(0xFF3F51B5);
  static const Color lightIndigo = Color(0xFF7986CB);
  static const Color darkIndigo = Color(0xFF303F9F);
  static const Color surfaceColor = Color(0xFFF8F9FF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surfaceColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Terms & Conditions',
          style: GoogleFonts.outfit(
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
            color: darkIndigo,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: darkIndigo,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.all(24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Terms and Conditions',
              style: GoogleFonts.outfit(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: darkIndigo,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Last Updated: ${DateTime.now().toString().substring(0, 10)}',
              style: GoogleFonts.outfit(
                fontSize: 14.sp,
                color: lightIndigo,
              ),
            ),
            SizedBox(height: 24.h),

            _buildSection(
              title: '1. Introduction',
              content:
                  'Welcome to Kebar Restaurant, your premier dining companion. These Terms and Conditions govern your use of our application and services. By using Kebar Restaurant, you agree to these terms.',
            ),

            _buildSection(
              title: '2. Definitions',
              content:
                  '"App" refers to Kebar Restaurant dining application.\n"Services" refers to the restaurant ordering, reservation, and dining features provided.\n"User," "You," and "Your" refer to the individual using the App.\n"We," "Us," and "Our" refer to the team operating Kebar Restaurant.',
            ),

            _buildSection(
              title: '3. Privacy & Data',
              content:
                  'We take your dining preferences and privacy seriously. Your order history, preferences, and personal information are private and protected. We collect and store your information securely and will never share your personal data without your explicit consent.',
            ),

            _buildSection(
              title: '4. User Content',
              content:
                  'The orders, preferences, and dining experiences you record in Kebar Restaurant are yours. While we provide tools to manage your dining experience, you are responsible for the content you create and share through the App.',
            ),

            _buildSection(
              title: '5. Dining Disclaimer',
              content:
                  'Kebar Restaurant is a dining and restaurant management tool, not a substitute for professional dietary advice. If you have specific dietary requirements or allergies, please consult with our staff.',
            ),

            _buildSection(
              title: '6. User Guidelines',
              content:
                  'Use Kebar Restaurant responsibly and authentically. Place genuine orders and provide honest feedback. Do not use the App to harm yourself or others. Respect the privacy of others if you choose to share your dining experiences.',
            ),

            _buildSection(
              title: '7. App Features',
              content:
                  'Kebar Restaurant provides menu browsing, ordering, reservation, and dining management features. While we strive for accuracy in our menu and service, the information provided should be considered current at the time of ordering.',
            ),

            _buildSection(
              title: '8. Changes & Updates',
              content:
                  'We may update these terms as we improve Kebar Restaurant. We\'ll notify you of significant changes. Your continued use of the App after changes indicates your acceptance of the updated terms.',
            ),

            _buildSection(
              title: '9. Support',
              content:
                  'If you need help with Kebar Restaurant or have questions about these terms, please contact our support team. We\'re here to help you make the most of your dining experience.',
            ),

            SizedBox(height: 30.h),

            // Accept button with gradient
            Container(
              width: double.infinity,
              height: 56.h,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    primaryIndigo,
                    lightIndigo,
                  ],
                ),
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: primaryIndigo.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
                child: Text(
                  'I Accept',
                  style: GoogleFonts.outfit(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: darkIndigo,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            content,
            style: GoogleFonts.outfit(
              fontSize: 16.sp,
              color: lightIndigo,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
