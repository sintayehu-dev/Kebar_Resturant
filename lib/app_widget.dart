import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kebar_restaurant/core/application/app/bloc/app_bloc.dart';
import 'package:kebar_restaurant/core/application/app/bloc/app_state.dart';
import 'package:kebar_restaurant/core/router/router.dart';
import 'package:kebar_restaurant/core/router/slide_transition.dart';
import 'package:kebar_restaurant/core/theme/app_theme.dart';

class AppWidget extends StatelessWidget {
  const AppWidget({super.key});
  @override
  Widget build(BuildContext context) {
    FlutterNativeSplash.remove();
    return BlocProvider(
      create: (context) => AppBloc(),
      child: const App(),
    );
  }
}

class App extends StatelessWidget {
  const App({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (context, child) => BlocConsumer<AppBloc, AppState>(
        listenWhen: (previous, current) => previous.isDarkMode != current.isDarkMode,
        listener: (context, state) {
          // Print debug info when theme changes
          debugPrint('Theme changed: isDarkMode = ${state.isDarkMode}');
        },
        buildWhen: (previous, current) => previous.isDarkMode != current.isDarkMode,
        builder: (context, state) => MaterialApp.router(
          theme: AppTheme.lightTheme().copyWith(
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CustomTransitionBuilder(),
              },
            ),
          ),
          darkTheme: AppTheme.darkTheme().copyWith(
            pageTransitionsTheme: const PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CustomTransitionBuilder(),
              },
            ),
          ),
   
          routerConfig: router,
          debugShowCheckedModeBanner: false,
          themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        ),
      ),
    );
  }
}
