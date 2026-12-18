import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:raff_app/core/services/prefs_service.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(_initialLocale(PrefsService()));

  static const String _key = 'language';
  static const int english = 0;
  static const int arabic = 1;

  static Locale _initialLocale(PrefsService prefs) {
    final saved = PrefsService.getInt(_key);
    if (saved != null) return _toLocale(saved);

    // First launch: follow the phone if it's in Arabic, otherwise English.
    final deviceIsArabic =
        PlatformDispatcher.instance.locale.languageCode == 'ar';
    return _toLocale(deviceIsArabic ? arabic : english);
  }

  static Locale _toLocale(int value) =>
      value == arabic ? const Locale('ar') : const Locale('en');

  bool get isArabic => state.languageCode == 'ar';

  Future<void> setLanguage(int value) async {
    emit(_toLocale(value)); // change the UI first
    await PrefsService.setData(_key, value); // then save
  }

  Future<void> toggle() => setLanguage(isArabic ? english : arabic);
}
