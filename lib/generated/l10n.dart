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

  /// `Stylish`
  String get appName {
    return Intl.message('Stylish', name: 'appName', desc: '', args: []);
  }

  /// `Coming Soon`
  String get comingSoonTitle {
    return Intl.message(
      'Coming Soon',
      name: 'comingSoonTitle',
      desc: '',
      args: [],
    );
  }

  /// `This screen is under construction.`
  String get comingSoonMessage {
    return Intl.message(
      'This screen is under construction.',
      name: 'comingSoonMessage',
      desc: '',
      args: [],
    );
  }

  /// `ID: {id}`
  String entityIdLabel(String id) {
    return Intl.message('ID: $id', name: 'entityIdLabel', desc: '', args: [id]);
  }

  /// `Back`
  String get backTooltip {
    return Intl.message('Back', name: 'backTooltip', desc: '', args: []);
  }

  /// `Skip`
  String get onboardingSkip {
    return Intl.message('Skip', name: 'onboardingSkip', desc: '', args: []);
  }

  /// `Prev`
  String get onboardingPrev {
    return Intl.message('Prev', name: 'onboardingPrev', desc: '', args: []);
  }

  /// `Next`
  String get onboardingNext {
    return Intl.message('Next', name: 'onboardingNext', desc: '', args: []);
  }

  /// `Get Started`
  String get onboardingGetStarted {
    return Intl.message(
      'Get Started',
      name: 'onboardingGetStarted',
      desc: '',
      args: [],
    );
  }

  /// `Choose Products`
  String get onboardingChooseProductsTitle {
    return Intl.message(
      'Choose Products',
      name: 'onboardingChooseProductsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Make Payment`
  String get onboardingMakePaymentTitle {
    return Intl.message(
      'Make Payment',
      name: 'onboardingMakePaymentTitle',
      desc: '',
      args: [],
    );
  }

  /// `Get Your Order`
  String get onboardingGetYourOrderTitle {
    return Intl.message(
      'Get Your Order',
      name: 'onboardingGetYourOrderTitle',
      desc: '',
      args: [],
    );
  }

  /// `Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.`
  String get onboardingDescription {
    return Intl.message(
      'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
      name: 'onboardingDescription',
      desc: '',
      args: [],
    );
  }

  /// `Step {current} of {total}`
  String onboardingStepSemantic(int current, int total) {
    return Intl.message(
      'Step $current of $total',
      name: 'onboardingStepSemantic',
      desc: '',
      args: [current, total],
    );
  }

  /// `Welcome\nBack!`
  String get loginTitle {
    return Intl.message(
      'Welcome\nBack!',
      name: 'loginTitle',
      desc: '',
      args: [],
    );
  }

  /// `Username or Email`
  String get usernameOrEmailHint {
    return Intl.message(
      'Username or Email',
      name: 'usernameOrEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get passwordHint {
    return Intl.message('Password', name: 'passwordHint', desc: '', args: []);
  }

  /// `Forgot Password?`
  String get forgotPassword {
    return Intl.message(
      'Forgot Password?',
      name: 'forgotPassword',
      desc: '',
      args: [],
    );
  }

  /// `Login`
  String get loginButton {
    return Intl.message('Login', name: 'loginButton', desc: '', args: []);
  }

  /// `- OR Continue with -`
  String get orContinueWith {
    return Intl.message(
      '- OR Continue with -',
      name: 'orContinueWith',
      desc: '',
      args: [],
    );
  }

  /// `Create An Account`
  String get createAnAccount {
    return Intl.message(
      'Create An Account',
      name: 'createAnAccount',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUp {
    return Intl.message('Sign Up', name: 'signUp', desc: '', args: []);
  }

  /// `Show password`
  String get showPasswordTooltip {
    return Intl.message(
      'Show password',
      name: 'showPasswordTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get hidePasswordTooltip {
    return Intl.message(
      'Hide password',
      name: 'hidePasswordTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Google`
  String get continueWithGoogle {
    return Intl.message(
      'Continue with Google',
      name: 'continueWithGoogle',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Apple`
  String get continueWithApple {
    return Intl.message(
      'Continue with Apple',
      name: 'continueWithApple',
      desc: '',
      args: [],
    );
  }

  /// `Continue with Facebook`
  String get continueWithFacebook {
    return Intl.message(
      'Continue with Facebook',
      name: 'continueWithFacebook',
      desc: '',
      args: [],
    );
  }

  /// `Username or email is required`
  String get usernameOrEmailRequiredError {
    return Intl.message(
      'Username or email is required',
      name: 'usernameOrEmailRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid email address`
  String get invalidEmailError {
    return Intl.message(
      'Please enter a valid email address',
      name: 'invalidEmailError',
      desc: '',
      args: [],
    );
  }

  /// `Password is required`
  String get passwordRequiredError {
    return Intl.message(
      'Password is required',
      name: 'passwordRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Password must be at least 8 characters`
  String get passwordMinLengthError {
    return Intl.message(
      'Password must be at least 8 characters',
      name: 'passwordMinLengthError',
      desc: '',
      args: [],
    );
  }

  /// `Unable to sign in. Please check your credentials and try again.`
  String get loginGenericError {
    return Intl.message(
      'Unable to sign in. Please check your credentials and try again.',
      name: 'loginGenericError',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password`
  String get forgotPasswordTitle {
    return Intl.message(
      'Forgot Password',
      name: 'forgotPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Forgot\npassword?`
  String get forgotPasswordHeading {
    return Intl.message(
      'Forgot\npassword?',
      name: 'forgotPasswordHeading',
      desc: '',
      args: [],
    );
  }

  /// `Enter your email address`
  String get enterEmailHint {
    return Intl.message(
      'Enter your email address',
      name: 'enterEmailHint',
      desc: '',
      args: [],
    );
  }

  /// `*`
  String get forgotPasswordNoticeStar {
    return Intl.message(
      '*',
      name: 'forgotPasswordNoticeStar',
      desc: '',
      args: [],
    );
  }

  /// ` We will send you a message to set or reset your new password`
  String get forgotPasswordNoticeMessage {
    return Intl.message(
      ' We will send you a message to set or reset your new password',
      name: 'forgotPasswordNoticeMessage',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submitButton {
    return Intl.message('Submit', name: 'submitButton', desc: '', args: []);
  }

  /// `Email address is required`
  String get emailRequiredError {
    return Intl.message(
      'Email address is required',
      name: 'emailRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Unable to send reset instructions. Please try again.`
  String get forgotPasswordGenericError {
    return Intl.message(
      'Unable to send reset instructions. Please try again.',
      name: 'forgotPasswordGenericError',
      desc: '',
      args: [],
    );
  }

  /// `If this email is registered, you will receive a reset link.`
  String get forgotPasswordSuccessMessage {
    return Intl.message(
      'If this email is registered, you will receive a reset link.',
      name: 'forgotPasswordSuccessMessage',
      desc: '',
      args: [],
    );
  }

  /// `Sign Up`
  String get signUpTitle {
    return Intl.message('Sign Up', name: 'signUpTitle', desc: '', args: []);
  }

  /// `Create an\naccount`
  String get signUpHeading {
    return Intl.message(
      'Create an\naccount',
      name: 'signUpHeading',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirmPasswordHint {
    return Intl.message(
      'Confirm Password',
      name: 'confirmPasswordHint',
      desc: '',
      args: [],
    );
  }

  /// `By clicking the `
  String get signUpTermsPrefix {
    return Intl.message(
      'By clicking the ',
      name: 'signUpTermsPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Register`
  String get signUpTermsHighlight {
    return Intl.message(
      'Register',
      name: 'signUpTermsHighlight',
      desc: '',
      args: [],
    );
  }

  /// ` button, you agree to the public offer`
  String get signUpTermsSuffix {
    return Intl.message(
      ' button, you agree to the public offer',
      name: 'signUpTermsSuffix',
      desc: '',
      args: [],
    );
  }

  /// `Create Account`
  String get createAccountButton {
    return Intl.message(
      'Create Account',
      name: 'createAccountButton',
      desc: '',
      args: [],
    );
  }

  /// `I Already Have an Account`
  String get alreadyHaveAccount {
    return Intl.message(
      'I Already Have an Account',
      name: 'alreadyHaveAccount',
      desc: '',
      args: [],
    );
  }

  /// `Please confirm your password`
  String get confirmPasswordRequiredError {
    return Intl.message(
      'Please confirm your password',
      name: 'confirmPasswordRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Passwords do not match`
  String get passwordsDoNotMatchError {
    return Intl.message(
      'Passwords do not match',
      name: 'passwordsDoNotMatchError',
      desc: '',
      args: [],
    );
  }

  /// `An account with this email or username already exists.`
  String get accountAlreadyExistsError {
    return Intl.message(
      'An account with this email or username already exists.',
      name: 'accountAlreadyExistsError',
      desc: '',
      args: [],
    );
  }

  /// `Unable to create your account. Please try again.`
  String get signUpGenericError {
    return Intl.message(
      'Unable to create your account. Please try again.',
      name: 'signUpGenericError',
      desc: '',
      args: [],
    );
  }

  /// `You want Authentic, here you go!`
  String get welcomeHeadline {
    return Intl.message(
      'You want Authentic, here you go!',
      name: 'welcomeHeadline',
      desc: '',
      args: [],
    );
  }

  /// `Find it here, buy it now!`
  String get welcomeSubtitle {
    return Intl.message(
      'Find it here, buy it now!',
      name: 'welcomeSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Get Started`
  String get welcomeGetStarted {
    return Intl.message(
      'Get Started',
      name: 'welcomeGetStarted',
      desc: '',
      args: [],
    );
  }

  /// `Home`
  String get homeTitle {
    return Intl.message('Home', name: 'homeTitle', desc: '', args: []);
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
