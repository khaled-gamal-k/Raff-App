import 'package:flutter/material.dart';

abstract class Helper {
  static String categoryNameLocalisationHelper(String categoryName, Locale locale) =>
      switch (categoryName) {
        'movies' || 'Movies' => locale.languageCode == 'ar' ? 'الأفلام' : 'Movies',
        'games' || 'Games' => locale.languageCode == 'ar' ? 'الألعاب' : 'Games',
        'anime' || 'Anime' => locale.languageCode == 'ar' ? 'الأنمي' : 'Anime',
        _ => '',
      };
}
