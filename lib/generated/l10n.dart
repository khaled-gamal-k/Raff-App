// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Raff`
  String get app_name {
    return Intl.message('Raff', name: 'app_name', desc: '', args: []);
  }

  /// `Everything you want to play and watch, in one shelf.`
  String get app_description {
    return Intl.message(
      'Everything you want to play and watch, in one shelf.',
      name: 'app_description',
      desc: '',
      args: [],
    );
  }

  /// `عربي`
  String get toggle_lang {
    return Intl.message('عربي', name: 'toggle_lang', desc: '', args: []);
  }

  /// `Email`
  String get email {
    return Intl.message('Email', name: 'email', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Confirm Password`
  String get confirm_password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_password',
      desc: '',
      args: [],
    );
  }

  /// `name@example.com`
  String get email_example {
    return Intl.message(
      'name@example.com',
      name: 'email_example',
      desc: '',
      args: [],
    );
  }

  /// `your name`
  String get name_example {
    return Intl.message('your name', name: 'name_example', desc: '', args: []);
  }

  /// `********`
  String get password_example {
    return Intl.message(
      '********',
      name: 'password_example',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your email`
  String get empty_email_error {
    return Intl.message(
      'Please enter your email',
      name: 'empty_email_error',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email`
  String get invalid_email_error {
    return Intl.message(
      'Please enter a valid email',
      name: 'invalid_email_error',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your name`
  String get empty_name_error {
    return Intl.message(
      'Please enter your name',
      name: 'empty_name_error',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your password`
  String get empty_password_error {
    return Intl.message(
      'Please enter your password',
      name: 'empty_password_error',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get short_password_error {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'short_password_error',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwords_do_not_match_error {
    return Intl.message(
      'Passwords do not match',
      name: 'passwords_do_not_match_error',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get login {
    return Intl.message('Log in', name: 'login', desc: '', args: []);
  }

  /// `Sign up`
  String get sign_up {
    return Intl.message('Sign up', name: 'sign_up', desc: '', args: []);
  }

  /// `Create an account`
  String get create_account {
    return Intl.message(
      'Create an account',
      name: 'create_account',
      desc: '',
      args: [],
    );
  }

  /// `Create your account`
  String get create_your_account {
    return Intl.message(
      'Create your account',
      name: 'create_your_account',
      desc: '',
      args: [],
    );
  }

  /// `Set up your Raff in a minute.`
  String get signup_description {
    return Intl.message(
      'Set up your Raff in a minute.',
      name: 'signup_description',
      desc: '',
      args: [],
    );
  }

  /// `Welcome back!`
  String get welcome_back {
    return Intl.message(
      'Welcome back!',
      name: 'welcome_back',
      desc: '',
      args: [],
    );
  }

  /// `New here?`
  String get new_here {
    return Intl.message('New here?', name: 'new_here', desc: '', args: []);
  }

  /// `Already have an account?`
  String get have_account {
    return Intl.message(
      'Already have an account?',
      name: 'have_account',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get forgot_password {
    return Intl.message(
      'Forgot Password?',
      name: 'forgot_password',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continue_with_google {
    return Intl.message(
      'Continue with Google',
      name: 'continue_with_google',
      desc: '',
      args: [],
    );
  }

  /// `or`
  String get or {
    return Intl.message('or', name: 'or', desc: '', args: []);
  }

  /// `Backlog`
  String get game_status_backlog {
    return Intl.message(
      'Backlog',
      name: 'game_status_backlog',
      desc: '',
      args: [],
    );
  }

  /// `Playing`
  String get game_status_playing {
    return Intl.message(
      'Playing',
      name: 'game_status_playing',
      desc: '',
      args: [],
    );
  }

  /// `Played`
  String get game_status_played {
    return Intl.message(
      'Played',
      name: 'game_status_played',
      desc: '',
      args: [],
    );
  }

  /// `Dropped`
  String get game_status_dropped {
    return Intl.message(
      'Dropped',
      name: 'game_status_dropped',
      desc: '',
      args: [],
    );
  }

  /// `Backlog`
  String get movie_status_backlog {
    return Intl.message(
      'Backlog',
      name: 'movie_status_backlog',
      desc: '',
      args: [],
    );
  }

  /// `Watching`
  String get movie_status_watching {
    return Intl.message(
      'Watching',
      name: 'movie_status_watching',
      desc: '',
      args: [],
    );
  }

  /// `Watched`
  String get movie_status_watched {
    return Intl.message(
      'Watched',
      name: 'movie_status_watched',
      desc: '',
      args: [],
    );
  }

  /// `Dropped`
  String get movie_status_dropped {
    return Intl.message(
      'Dropped',
      name: 'movie_status_dropped',
      desc: '',
      args: [],
    );
  }

  /// `Games`
  String get category_games {
    return Intl.message('Games', name: 'category_games', desc: '', args: []);
  }

  /// `Movies`
  String get category_movies {
    return Intl.message('Movies', name: 'category_movies', desc: '', args: []);
  }

  /// `Anime`
  String get category_anime {
    return Intl.message('Anime', name: 'category_anime', desc: '', args: []);
  }

  /// `Up next`
  String get up_next {
    return Intl.message('Up next', name: 'up_next', desc: '', args: []);
  }

  /// `{count, plural, =0{No games} =1{1 game} other{{count} games}}`
  String games_count(int count) {
    return Intl.plural(
      count,
      zero: 'No games',
      one: '1 game',
      other: '$count games',
      name: 'games_count',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =0{No movies} =1{1 movie} other{{count} movies}}`
  String movies_count(int count) {
    return Intl.plural(
      count,
      zero: 'No movies',
      one: '1 movie',
      other: '$count movies',
      name: 'movies_count',
      desc: '',
      args: [count],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
