// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file: strict_top_level_inference,unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(count) =>
      "${Intl.plural(count, zero: 'No games', one: '1 game', other: '${count} games')}";

  static String m1(count) =>
      "${Intl.plural(count, zero: 'No movies', one: '1 movie', other: '${count} movies')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_description": MessageLookupByLibrary.simpleMessage(
      "Everything you want to play and watch, in one shelf.",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("Raff"),
    "category_anime": MessageLookupByLibrary.simpleMessage("Anime"),
    "category_games": MessageLookupByLibrary.simpleMessage("Games"),
    "category_movies": MessageLookupByLibrary.simpleMessage("Movies"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirm Password",
    ),
    "continue_with_google": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "create_account": MessageLookupByLibrary.simpleMessage("Create an account"),
    "create_your_account": MessageLookupByLibrary.simpleMessage(
      "Create your account",
    ),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "email_example": MessageLookupByLibrary.simpleMessage("name@example.com"),
    "empty_email_error": MessageLookupByLibrary.simpleMessage(
      "Please enter your email",
    ),
    "empty_name_error": MessageLookupByLibrary.simpleMessage(
      "Please enter your name",
    ),
    "empty_password_error": MessageLookupByLibrary.simpleMessage(
      "Please enter your password",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "game_status_backlog": MessageLookupByLibrary.simpleMessage("Backlog"),
    "game_status_dropped": MessageLookupByLibrary.simpleMessage("Dropped"),
    "game_status_played": MessageLookupByLibrary.simpleMessage("Played"),
    "game_status_playing": MessageLookupByLibrary.simpleMessage("Playing"),
    "games_count": m0,
    "have_account": MessageLookupByLibrary.simpleMessage(
      "Already have an account?",
    ),
    "invalid_email_error": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Log in"),
    "movie_status_backlog": MessageLookupByLibrary.simpleMessage("Backlog"),
    "movie_status_dropped": MessageLookupByLibrary.simpleMessage("Dropped"),
    "movie_status_watched": MessageLookupByLibrary.simpleMessage("Watched"),
    "movie_status_watching": MessageLookupByLibrary.simpleMessage("Watching"),
    "movies_count": m1,
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "name_example": MessageLookupByLibrary.simpleMessage("your name"),
    "new_here": MessageLookupByLibrary.simpleMessage("New here?"),
    "or": MessageLookupByLibrary.simpleMessage("or"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "password_example": MessageLookupByLibrary.simpleMessage("********"),
    "passwords_do_not_match_error": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "short_password_error": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "sign_up": MessageLookupByLibrary.simpleMessage("Sign up"),
    "signup_description": MessageLookupByLibrary.simpleMessage(
      "Set up your Raff in a minute.",
    ),
    "toggle_lang": MessageLookupByLibrary.simpleMessage("عربي"),
    "up_next": MessageLookupByLibrary.simpleMessage("Up next"),
    "welcome_back": MessageLookupByLibrary.simpleMessage("Welcome back!"),
  };
}
