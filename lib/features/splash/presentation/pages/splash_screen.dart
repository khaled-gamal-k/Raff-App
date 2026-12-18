import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:raff_app/core/extensions/widgets_extensions.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routers/routers_constants.dart';
import '../../../../core/shared/widgets/app_loader.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_style.dart';
import '../../../../core/utils/app_constants.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            loggedIn: () => context.go(Routers.home),
            initial: () => context.go(Routers.login),
          );
        },
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 10.h,
            children: [
              Text(context.l10n.app_name, style: AppTextStyles.display46ExBold),
              Text(context.l10n.app_description, style: AppTextStyles.body15Muted),
              100.height,
              SvgPicture.asset(AppConstants.splashLogo, fit: .cover),
              30.height,
              const AppLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
