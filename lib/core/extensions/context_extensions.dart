import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:raff_app/generated/l10n.dart';

extension ContextExtensions on BuildContext {
  // MediaQuery
  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  // Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colors => Theme.of(this).colorScheme;

  // Localization
  S get l10n => S.of(this);

  // Navigation
  void pop() => GoRouter.of(this).pop();
  void go(String route) => GoRouter.of(this).go(route);
  void push(String route) => GoRouter.of(this).push(route);
  void pushReplacement(String route) => GoRouter.of(this).pushReplacement(route);

  // SnackBar
  void showSnackBar({required String message, bool isError = true}) {
    ScaffoldMessenger.of(this).clearSnackBars();
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        showCloseIcon: true,
      ),
    );
  }
}
