// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(count) =>
      "${Intl.plural(count, zero: 'لا توجد ألعاب', one: 'لعبة واحدة', two: 'لعبتان', few: '${count} ألعاب', many: '${count} لعبة', other: '${count} لعبة')}";

  static String m1(count) =>
      "${Intl.plural(count, zero: 'لا توجد أفلام', one: 'فيلم واحد', two: 'فيلمان', few: '${count} أفلام', many: '${count} فيلمًا', other: '${count} فيلم')}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "app_description": MessageLookupByLibrary.simpleMessage(
      "كل ما تريد لعبه ومشاهدته، على رف واحد.",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("رف"),
    "category_anime": MessageLookupByLibrary.simpleMessage("الأنمي"),
    "category_games": MessageLookupByLibrary.simpleMessage("الألعاب"),
    "category_movies": MessageLookupByLibrary.simpleMessage("الأفلام"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "continue_with_google": MessageLookupByLibrary.simpleMessage(
      "متابعة مع جوجل",
    ),
    "create_account": MessageLookupByLibrary.simpleMessage("إنشاء حساب"),
    "create_your_account": MessageLookupByLibrary.simpleMessage("أنشئ حسابك"),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "email_example": MessageLookupByLibrary.simpleMessage("name@example.com"),
    "empty_email_error": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريدك الإلكتروني",
    ),
    "empty_name_error": MessageLookupByLibrary.simpleMessage("يرجى إدخال اسمك"),
    "empty_password_error": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "game_status_backlog": MessageLookupByLibrary.simpleMessage("لم ألعبها"),
    "game_status_dropped": MessageLookupByLibrary.simpleMessage("تركتها"),
    "game_status_played": MessageLookupByLibrary.simpleMessage("لعبتها"),
    "game_status_playing": MessageLookupByLibrary.simpleMessage("ألعبها الآن"),
    "games_count": m0,
    "have_account": MessageLookupByLibrary.simpleMessage(
      "هل لديك حساب بالفعل؟",
    ),
    "invalid_email_error": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريد إلكتروني صحيح",
    ),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "movie_status_backlog": MessageLookupByLibrary.simpleMessage("لم أشاهده"),
    "movie_status_dropped": MessageLookupByLibrary.simpleMessage("تركته"),
    "movie_status_watched": MessageLookupByLibrary.simpleMessage("شاهدته"),
    "movie_status_watching": MessageLookupByLibrary.simpleMessage(
      "أشاهده الآن",
    ),
    "movies_count": m1,
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "name_example": MessageLookupByLibrary.simpleMessage("اسمك"),
    "new_here": MessageLookupByLibrary.simpleMessage("هل أنت جديد هنا؟"),
    "or": MessageLookupByLibrary.simpleMessage("أو"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "password_example": MessageLookupByLibrary.simpleMessage("********"),
    "passwords_do_not_match_error": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور غير متطابقة",
    ),
    "short_password_error": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون كلمة المرور مكونة من 8 أحرف على الأقل",
    ),
    "sign_up": MessageLookupByLibrary.simpleMessage("التسجيل"),
    "signup_description": MessageLookupByLibrary.simpleMessage(
      "جهّز رفّك في دقيقة.",
    ),
    "toggle_lang": MessageLookupByLibrary.simpleMessage("English"),
    "up_next": MessageLookupByLibrary.simpleMessage("التالي"),
    "welcome_back": MessageLookupByLibrary.simpleMessage("مرحباً بعودتك!"),
  };
}
