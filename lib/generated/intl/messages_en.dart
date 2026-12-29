// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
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
  String get localeName => 'en';

  static String m0(id) => "ID: ${id}";

  static String m1(current, total) => "Step ${current} of ${total}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "appName": MessageLookupByLibrary.simpleMessage("Stylish"),
    "backTooltip": MessageLookupByLibrary.simpleMessage("Back"),
    "comingSoonMessage": MessageLookupByLibrary.simpleMessage(
      "This screen is under construction.",
    ),
    "comingSoonTitle": MessageLookupByLibrary.simpleMessage("Coming Soon"),
    "continueWithApple": MessageLookupByLibrary.simpleMessage(
      "Continue with Apple",
    ),
    "continueWithFacebook": MessageLookupByLibrary.simpleMessage(
      "Continue with Facebook",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(
      "Create An Account",
    ),
    "entityIdLabel": m0,
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Forgot Password",
    ),
    "hidePasswordTooltip": MessageLookupByLibrary.simpleMessage(
      "Hide password",
    ),
    "homeTitle": MessageLookupByLibrary.simpleMessage("Home"),
    "invalidEmailError": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email address",
    ),
    "loginButton": MessageLookupByLibrary.simpleMessage("Login"),
    "loginGenericError": MessageLookupByLibrary.simpleMessage(
      "Unable to sign in. Please check your credentials and try again.",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Welcome\nBack!"),
    "onboardingChooseProductsTitle": MessageLookupByLibrary.simpleMessage(
      "Choose Products",
    ),
    "onboardingDescription": MessageLookupByLibrary.simpleMessage(
      "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.",
    ),
    "onboardingGetStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "onboardingGetYourOrderTitle": MessageLookupByLibrary.simpleMessage(
      "Get Your Order",
    ),
    "onboardingMakePaymentTitle": MessageLookupByLibrary.simpleMessage(
      "Make Payment",
    ),
    "onboardingNext": MessageLookupByLibrary.simpleMessage("Next"),
    "onboardingPrev": MessageLookupByLibrary.simpleMessage("Prev"),
    "onboardingSkip": MessageLookupByLibrary.simpleMessage("Skip"),
    "onboardingStepSemantic": m1,
    "orContinueWith": MessageLookupByLibrary.simpleMessage(
      "- OR Continue with -",
    ),
    "passwordHint": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordMinLengthError": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "passwordRequiredError": MessageLookupByLibrary.simpleMessage(
      "Password is required",
    ),
    "showPasswordTooltip": MessageLookupByLibrary.simpleMessage(
      "Show password",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signUpTitle": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "usernameOrEmailHint": MessageLookupByLibrary.simpleMessage(
      "Username or Email",
    ),
    "usernameOrEmailRequiredError": MessageLookupByLibrary.simpleMessage(
      "Username or email is required",
    ),
  };
}
