import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import 'cart_state_listener.dart';

/// Cart icon button with item count badge
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CartStateListener(
      builder: (context, itemCount, subtotal) {
        return Stack(
          children: [
            IconButton(
              onPressed: () {
                // Navigate to cart page
                context.go('/cart');
              },
                        icon: Icon(
            Icons.shopping_cart_outlined,
            color: Colors.white,
            size: 24.sp,
          ),
            ),
            // Cart item count badge - only show if there are items
            if (itemCount > 0)
              Positioned(
                right: 8.w,
                top: 8.h,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryOrange,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  constraints: BoxConstraints(
                    minWidth: 20.w,
                    minHeight: 20.h,
                  ),
                  child: Text(
                    '$itemCount',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
