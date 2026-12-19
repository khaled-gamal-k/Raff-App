import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/signup_screen.dart';
import '../../features/home/presentation/cubit/category_cubit.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../../features/splash/presentation/pages/splash_screen.dart';
import '../services/get_it_service.dart';
import 'routers_constants.dart';

import '../services/prefs_service.dart';
import '../utils/app_constants.dart';

class AppRouter {
  static final GoRouter routers = GoRouter(
    redirect: (context, state) {
      final location = state.matchedLocation;
      final isLoggedIn = PrefsService.getBool(AppConstants.isLoggedIn) ?? false;
      final isAuthRoute = [Routers.login, Routers.register].contains(location);
      final isSplashRoute = location == Routers.splash;

      if (isSplashRoute) return null;

      if (!isLoggedIn && !isAuthRoute) {
        return Routers.login;
      }

      if (isLoggedIn && isAuthRoute) {
        return Routers.home;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: Routers.splash,
        builder: (_, _) => BlocProvider(
          create: (_) => getIt<AuthCubit>()..checkLoginStatus(),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: Routers.login,
        builder: (_, _) =>
            BlocProvider(create: (_) => getIt<AuthCubit>(), child: const LoginScreen()),
      ),
      GoRoute(
        path: Routers.register,
        builder: (_, _) =>
            BlocProvider(create: (_) => getIt<AuthCubit>(), child: const SignUpScreen()),
      ),
      GoRoute(
        path: Routers.home,
        builder: (_, _) => BlocProvider(
          create: (_) => getIt<CategoryCubit>()..fetchCategories(),
          child: const HomeScreen(),
        ),
      ),
    ],
  );
}
