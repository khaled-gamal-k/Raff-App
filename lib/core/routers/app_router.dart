import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/signup_screen.dart';
import '../../features/home/presentation/pages/home_screen.dart';
import '../extensions/strings_extensions.dart';
import '../services/get_it_service.dart';
import 'routers_constants.dart';

import 'package:go_router/go_router.dart';

import '../services/prefs_service.dart';
import '../utils/app_constants.dart';

class AppRouter {
  static final GoRouter routers = GoRouter(
    redirect: (context, state) {
      final token = PrefsService.getString(AppConstants.accessToken);

      final isLoggedIn = token.isNotNullOrEmpty;
      final isAuthRoute = [Routers.login, Routers.register].contains(state.matchedLocation);

      //! Not logged in user → block private routes
      // if (!isLoggedIn && !isAuthRoute) {
      //   return Routers.login;
      // }

      return null; // no redirect
    },
    routes: [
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
      GoRoute(path: Routers.home, builder: (_, _) => const HomeScreen()),
    ],
  );
}
