import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:raff_app/core/routers/routers_constants.dart';
import 'package:raff_app/core/theme/colors.dart';

import '../../../../core/extensions/strings_extensions.dart';
import '../../../../core/extensions/widgets_extensions.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/shared/widgets/app_button.dart';
import '../../../../core/shared/widgets/gradient_bg.dart';
import '../../../../core/shared/widgets/lang_cubit.dart';
import '../../../../core/shared/widgets/loading_overlay.dart';
import '../../../../core/theme/text_style.dart';
import '../../../../core/utils/app_constants.dart';
import '../cubit/auth_cubit.dart';
import '../widgets/auth_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidateMode = .disabled;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
    _autoValidateMode = .disabled;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            success: () => context.go(Routers.home),
            loggedIn: () => context.go(Routers.home),
            failure: (error) =>
                context.showSnackBar(message: error, isError: true),
          );
        },
        buildWhen: (previous, current) =>
            previous.mapOrNull(loading: (_) => true) !=
            current.mapOrNull(loading: (_) => true),
        builder: (context, state) {
          return LoadingOverlay(
            isLoading: state.mapOrNull(loading: (_) => true) ?? false,
            child: GradientBG(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  autovalidateMode: _autoValidateMode,
                  child: Column(
                    spacing: 5.h,
                    crossAxisAlignment: .center,
                    children: [
                      //! Toggle Language Card
                      _toggleLangCard(context),

                      //! App Logo & Description
                      SvgPicture.asset(AppConstants.svgCovers, height: 130.h),
                      5.height,

                      Text(
                        context.l10n.create_your_account,
                        style: AppTextStyles.headline36ExBold,
                      ),
                      Text(
                        context.l10n.app_description,
                        style: AppTextStyles.body15Muted,
                        textAlign: .center,
                      ),
                      5.height,

                      //! Name TextField
                      AuthTextField(
                        controller: _nameController,
                        label: context.l10n.name,
                        hintText: context.l10n.name_example,
                        prefixIcon: Icons.person_outline,
                        keyboardType: .text,
                        textInputAction: .next,
                        validator: (text) {
                          if (text.isNullOrEmpty) {
                            return context.l10n.empty_name_error;
                          }
                          return null;
                        },
                      ),

                      //! Email TextField
                      AuthTextField(
                        controller: _emailController,
                        label: context.l10n.email,
                        hintText: context.l10n.email_example,
                        prefixIcon: Icons.email_outlined,
                        keyboardType: .emailAddress,
                        textInputAction: .next,
                        validator: (text) {
                          if (text.isNullOrEmpty) {
                            return context.l10n.empty_email_error;
                          }
                          if (!text.isEmail) {
                            return context.l10n.invalid_email_error;
                          }
                          return null;
                        },
                      ),

                      //! Password TextField
                      AuthTextField(
                        controller: _passwordController,
                        label: context.l10n.password,
                        hintText: context.l10n.password_example,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        textInputAction: .next,
                        validator: (text) {
                          if (text.isNullOrEmpty) {
                            return context.l10n.empty_password_error;
                          }
                          return null;
                        },
                      ),

                      //! Confirm Password TextField
                      AuthTextField(
                        controller: _confirmPasswordController,
                        label: context.l10n.confirm_password,
                        hintText: context.l10n.password_example,
                        prefixIcon: Icons.lock_outline,
                        isPassword: true,
                        textInputAction: .done,
                        validator: (text) {
                          if (text.isNullOrEmpty) {
                            return context.l10n.empty_password_error;
                          }
                          if (text != _passwordController.text) {
                            return context.l10n.passwords_do_not_match_error;
                          }
                          return null;
                        },
                      ),

                      //! Forgot Password Button
                      _forgotPasswordButton(context),

                      //! Login Button
                      AppButton(label: context.l10n.login, onTap: _submitLogin),

                      _orRow(context),

                      //! Continue with Google Button
                      // TODO: hide or disable until Google sign-in is built.
                      AppButton(
                        label: context.l10n.continue_with_google,
                        bgColor: AppColors.surface,
                        onTap: () {},
                      ),
                      10.height,

                      //! Go to Login Button
                      _goToLogin(context),
                    ],
                  ).paddingSym(h: 20),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _toggleLangCard(BuildContext context) => Align(
    alignment: .centerEnd,
    child: Card(
      clipBehavior: .antiAlias,
      child: InkWell(
        onTap: _toggleLang,
        child: Text(
          context.l10n.toggle_lang,
          style: AppTextStyles.body14Muted,
        ).paddingAll(15),
      ),
    ),
  );

  Widget _forgotPasswordButton(BuildContext context) => Align(
    alignment: .centerEnd,
    child: TextButton(
      onPressed: _forgotPassword,
      child: Text(
        context.l10n.forgot_password,
        style: AppTextStyles.body14Muted,
      ),
    ),
  );

  Widget _orRow(BuildContext context) => Row(
    spacing: 10,
    children: [
      const Expanded(child: Divider(thickness: 1, color: AppColors.divider)),
      Text(context.l10n.or, style: AppTextStyles.body14Muted),
      const Expanded(child: Divider(thickness: 1, color: AppColors.divider)),
    ],
  );

  Widget _goToLogin(BuildContext context) => Row(
    mainAxisAlignment: .center,
    mainAxisSize: .min,
    children: [
      Text(context.l10n.have_account, style: AppTextStyles.body14Muted),
      TextButton(
        onPressed: () => context.go(Routers.login),
        child: Text(context.l10n.login, style: AppTextStyles.link14Bold),
      ),
    ],
  );

  void _toggleLang() async => await context.read<LanguageCubit>().toggle();

  void _forgotPassword() {}

  void _submitLogin() {
    if (_formKey.currentState!.validate()) {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      context.read<AuthCubit>().register(name, email, password);
    } else {
      setState(() {
        _autoValidateMode = .always;
      });
    }
  }
}
