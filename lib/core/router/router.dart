import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/navigation/navigation_service.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/presentation/animations/page_transitions.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/login/login_screen.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/onboarding/onboarding_screen.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/registration/registration_screen.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/terms/terms_and_conditions_screen.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/verification/otp_verification_screen.dart';
import 'package:kebar_restaurant/features/auth/presentation/pages/splash/splash_screen.dart';
import 'package:kebar_restaurant/core/presentation/main/main_screen.dart';
import 'package:kebar_restaurant/core/presentation/main/shell_page.dart';

import 'package:kebar_restaurant/features/table_reservation/presentation/pages/table_reservation_page.dart';
// duplicate imports removed
import 'package:kebar_restaurant/features/table_reservation/application/bloc/table_bloc.dart';
import 'package:kebar_restaurant/features/menu/presentation/pages/menu_page.dart';
import 'package:kebar_restaurant/features/menu/presentation/pages/food_detail_page.dart';
import 'package:kebar_restaurant/features/cart/presentation/pages/cart_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';
import 'package:kebar_restaurant/features/orders/application/bloc/order_bloc.dart';
import 'package:kebar_restaurant/features/orders/presentation/pages/order_history_page.dart';
import 'package:kebar_restaurant/features/orders/presentation/pages/order_detail_page.dart';
import 'package:kebar_restaurant/features/orders/presentation/pages/add_order_items_page.dart';
import 'package:kebar_restaurant/features/invoice/presentation/pages/invoice_page.dart';
import 'package:kebar_restaurant/features/invoice/presentation/pages/invoice_history_page.dart';
import 'package:kebar_restaurant/features/profile/presentation/pages/profile_page.dart';
import 'package:kebar_restaurant/features/profile/presentation/pages/update_profile_page.dart';

final router = GoRouter(
    navigatorKey: NavigationService.navigatorKey,
    initialLocation: '/${RouteName.splash}',
    routes: [
      // Splash
      GoRoute(
        name: RouteName.splash,
        path: '/${RouteName.splash}',
        builder: (context, state) => const SplashPage(),
      ),

      // Onboarding
      GoRoute(
        name: RouteName.onboarding,
        path: '/${RouteName.onboarding}',
        builder: (context, state) => const OnboardingPage(),
      ),

      // Registration
      GoRoute(
        name: RouteName.registrationScreen,
        path: '/${RouteName.registrationScreen}',
        builder: (context, state) => const RegistrationScreen(),
      ),

      // Login
      GoRoute(
        name: RouteName.login,
        path: '/${RouteName.login}',
        builder: (context, state) => const LoginScreen(),
      ),

      // OTP Verification
      GoRoute(
        name: RouteName.otpVerification,
        path: '/${RouteName.otpVerification}',
        builder: (context, state) {
          final Map<String, dynamic> extra =
              state.extra as Map<String, dynamic>;
          return OTPVerificationScreen(
            phoneNumber: extra['phoneNumber'] as String,
            expiresAt: extra['expiresAt'] as DateTime?,
          );
        },
      ),

      // Terms and Conditions
      GoRoute(
        name: RouteName.termsAndConditionsScreen,
        path: '/${RouteName.termsAndConditionsScreen}',
        builder: (context, state) => const TermsAndConditionsScreen(),
      ),

      // Food Detail with deep linking support
      GoRoute(
        name: RouteName.foodDetail,
        path: '/${RouteName.foodDetail}/:foodId',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          Widget child;
          // If food is passed via extra, use it; otherwise create from ID
          if (extra != null && extra.containsKey('food')) {
            child = FoodDetailPage(
              food: extra['food'],
              heroTag: extra['heroTag'],
            );
          } else {
            // For deep linking, we would need to fetch the food item by ID
            // For now, redirect to menu page if no extra data is provided
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go('/${RouteName.menu}');
            });
            child = const _Empty();
          }

          return state.slideFromBottom(child);
        },
      ),

      // Order Detail with deep linking support
      GoRoute(
        name: RouteName.orderDetail,
        path: '/${RouteName.orderDetail}/:orderId',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          Widget child;
          // If order is passed via extra, use it; otherwise create from ID
          if (extra != null && extra.containsKey('order')) {
            child = OrderDetailPage(
              order: extra['order'],
              onCancel: extra['onCancel'],
              onReorder: extra['onReorder'],
              onContactRestaurant: extra['onContactRestaurant'],
            );
          } else {
            // For deep linking, we would need to fetch the order by ID
            // For now, redirect to order history page if no extra data is provided
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go('/${RouteName.orderHistory}');
            });
            child = const _Empty();
          }

          return state.slideFromRight(child);
        },
      ),

      // Invoice with deep linking support
      GoRoute(
        name: RouteName.invoice,
        path: '/${RouteName.invoice}/:invoiceId',
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          Widget child;
          // If invoice is passed via extra, use it; otherwise create from ID
          if (extra != null && extra.containsKey('invoice')) {
            child = InvoicePage(invoice: extra['invoice']);
          } else {
            // For deep linking, we would need to fetch the invoice by ID
            // For now, redirect to order history page if no extra data is provided
            WidgetsBinding.instance.addPostFrameCallback((_) {
              context.go('/${RouteName.orderHistory}');
            });
            child = const _Empty();
          }

          return state.slideFromRight(child);
        },
      ),

      // Cart (standalone route for direct access)
      GoRoute(
        name: RouteName.cart,
        path: '/${RouteName.cart}',
        pageBuilder: (context, state) {
          final widget = MultiBlocProvider(
            providers: [
              BlocProvider<OrderBloc>(create: (_) => getIt<OrderBloc>()),
              BlocProvider<TableBloc>(create: (_) => getIt<TableBloc>()),
            ],
            child: const CartPage(),
          );
          return state.slideFromRight(widget);
        },
      ),

      // Add Order Items page
      GoRoute(
        name: 'addOrderItems',
        path: '/add-order-items',
        pageBuilder: (context, state) {
          final extra = (state.extra as Map<String, dynamic>?) ?? {};
          final orderId = extra['orderId'] as String?;
          final items = extra['items'];
          final widget = BlocProvider<OrderBloc>(
            create: (_) => getIt<OrderBloc>(),
            child: AddOrderItemsPage(
              orderId: orderId ?? '',
              items: items,
            ),
          );
          return state.slideFromRight(widget);
        },
      ),

      // Table Reservation with slide transition
      GoRoute(
        name: RouteName.tableReservation,
        path: '/${RouteName.tableReservation}',
        pageBuilder: (context, state) {
          final widget = BlocProvider<TableBloc>(
            create: (_) => getIt<TableBloc>(),
            child: const TableReservationPage(),
          );
          return state.slideFromRight(widget);
        },
      ),

      // Settings
      // GoRoute(
      //   name: RouteName.settings,
      //   path: '/${RouteName.settings}',
      //   builder: (context, state) => const SettingsPage(),
      // ),

      // Register
      // GoRoute(
      //   name: RouteName.register,
      //   path: '/${RouteName.register}',
      //   builder: (context, state) => const RegisterPage(),
      // ),

      // Shell Route for Main Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ShellPage(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                name: RouteName.mainScreen,
                path: '/${RouteName.mainScreen}',
                builder: (context, state) => const MainScreen(),
              ),
            ],
          ),
          // Branch 1: Menu
          StatefulShellBranch(
            initialLocation: '/${RouteName.menu}',
            routes: [
              GoRoute(
                name: RouteName.menu,
                path: '/${RouteName.menu}',
                builder: (context, state) => const MenuPage(),
              ),
            ],
          ),
          // Branch 2: Orders
          StatefulShellBranch(
            initialLocation: '/${RouteName.orderHistory}',
            routes: [
              GoRoute(
                name: RouteName.orderHistory,
                path: '/${RouteName.orderHistory}',
                builder: (context, state) => const OrderHistoryPage(),
              ),
              GoRoute(
                name: 'invoiceHistory',
                path: '/invoice-history',
                builder: (context, state) => const InvoiceHistoryPage(),
              ),
            ],
          ),
          // Branch 3: Profile
          StatefulShellBranch(
            initialLocation: '/${RouteName.profile}',
            routes: [
              GoRoute(
                name: RouteName.profile,
                path: '/${RouteName.profile}',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),

      // Update Profile
      GoRoute(
        name: RouteName.updateProfile,
        path: '/update-profile',
        builder: (context, state) => const UpdateProfilePage(),
      ),
    ]);

class _Empty extends StatelessWidget {
  const _Empty();
  @override
  Widget build(BuildContext context) => Container();
}
