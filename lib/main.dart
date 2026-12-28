import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/routers/app_router.dart';
import 'core/services/get_it_service.dart';
import 'core/shared/widgets/lang_cubit.dart';
import 'core/theme/theme.dart';
import 'generated/l10n.dart';
import 'core/services/prefs_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsService.init();
  setupGetIt();
  await dotenv.load();
  final supabaseURL = dotenv.get('SUPABASE_URL');
  final supabaseKey = dotenv.get('SUPABASE_ANON_KEY');
  await Supabase.initialize(url: supabaseURL, publishableKey: supabaseKey);
  runApp(
    BlocProvider(
      create: (context) => getIt<LanguageCubit>(),
      child: const RaffApp(),
    ),
  );
}

class RaffApp extends StatelessWidget {
  const RaffApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (context, _) => BlocBuilder<LanguageCubit, Locale>(
        builder: (context, locale) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'RAFF APP',
          locale: const Locale('en'),
          themeMode: .dark,
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          darkTheme: AppTheme.dark,
          routerConfig: AppRouter.routers,
        ),
      ),
    );
  }
}
