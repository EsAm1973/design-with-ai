// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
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

  static String m0(id) => "المعرّف: ${id}";

  static String m1(current, total) => "الخطوة ${current} من ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appName": MessageLookupByLibrary.simpleMessage("Stylish"),
    "backTooltip": MessageLookupByLibrary.simpleMessage("رجوع"),
    "comingSoonMessage": MessageLookupByLibrary.simpleMessage(
      "هذه الشاشة قيد التطوير حالياً.",
    ),
    "comingSoonTitle": MessageLookupByLibrary.simpleMessage("قريباً"),
    "entityIdLabel": m0,
    "onboardingChooseProductsTitle": MessageLookupByLibrary.simpleMessage(
      "اختر منتجاتك",
    ),
    "onboardingDescription": MessageLookupByLibrary.simpleMessage(
      "تصفح أحدث المنتجات والعروض الحصرية بكل سهولة، واختر ما يناسب ذوقك واستمتع بتجربة تسوق سلسة وآمنة.",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("ابدأ الآن"),
    "onboardingGetYourOrderTitle": MessageLookupByLibrary.simpleMessage(
      "استلم طلبك",
    ),
    "onboardingMakePaymentTitle": MessageLookupByLibrary.simpleMessage(
      "أتمم الدفع",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("التالي"),
    "onboardingPrev": MessageLookupByLibrary.simpleMessage("السابق"),
    "onboardingSkip": MessageLookupByLibrary.simpleMessage("تخطي"),
    "onboardingStepSemantic": m1,
  };
}
