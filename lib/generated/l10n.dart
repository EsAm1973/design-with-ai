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

  /// `Home`
  String get navHome {
    return Intl.message('Home', name: 'navHome', desc: '', args: []);
  }

  /// `Wishlist`
  String get navWishlist {
    return Intl.message('Wishlist', name: 'navWishlist', desc: '', args: []);
  }

  /// `Cart`
  String get navCart {
    return Intl.message('Cart', name: 'navCart', desc: '', args: []);
  }

  /// `Search`
  String get navSearch {
    return Intl.message('Search', name: 'navSearch', desc: '', args: []);
  }

  /// `Setting`
  String get navSetting {
    return Intl.message('Setting', name: 'navSetting', desc: '', args: []);
  }

  /// `Menu`
  String get menuTitle {
    return Intl.message('Menu', name: 'menuTitle', desc: '', args: []);
  }

  /// `Profile`
  String get profileTitle {
    return Intl.message('Profile', name: 'profileTitle', desc: '', args: []);
  }

  /// `Search any Product..`
  String get searchAnyProductHint {
    return Intl.message(
      'Search any Product..',
      name: 'searchAnyProductHint',
      desc: '',
      args: [],
    );
  }

  /// `Clear search`
  String get clearSearchTooltip {
    return Intl.message(
      'Clear search',
      name: 'clearSearchTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Voice search`
  String get voiceSearchTooltip {
    return Intl.message(
      'Voice search',
      name: 'voiceSearchTooltip',
      desc: '',
      args: [],
    );
  }

  /// `All Featured`
  String get allFeatured {
    return Intl.message(
      'All Featured',
      name: 'allFeatured',
      desc: '',
      args: [],
    );
  }

  /// `Sort`
  String get sortLabel {
    return Intl.message('Sort', name: 'sortLabel', desc: '', args: []);
  }

  /// `Filter`
  String get filterLabel {
    return Intl.message('Filter', name: 'filterLabel', desc: '', args: []);
  }

  /// `Beauty`
  String get categoryBeauty {
    return Intl.message('Beauty', name: 'categoryBeauty', desc: '', args: []);
  }

  /// `Fashion`
  String get categoryFashion {
    return Intl.message('Fashion', name: 'categoryFashion', desc: '', args: []);
  }

  /// `Kids`
  String get categoryKids {
    return Intl.message('Kids', name: 'categoryKids', desc: '', args: []);
  }

  /// `Mens`
  String get categoryMens {
    return Intl.message('Mens', name: 'categoryMens', desc: '', args: []);
  }

  /// `Womens`
  String get categoryWomens {
    return Intl.message('Womens', name: 'categoryWomens', desc: '', args: []);
  }

  /// `Gifts`
  String get categoryGifts {
    return Intl.message('Gifts', name: 'categoryGifts', desc: '', args: []);
  }

  /// `50-40% OFF`
  String get promoOfferTitle {
    return Intl.message(
      '50-40% OFF',
      name: 'promoOfferTitle',
      desc: '',
      args: [],
    );
  }

  /// `Now in (product)`
  String get promoOfferLine1 {
    return Intl.message(
      'Now in (product)',
      name: 'promoOfferLine1',
      desc: '',
      args: [],
    );
  }

  /// `All colours`
  String get promoOfferLine2 {
    return Intl.message(
      'All colours',
      name: 'promoOfferLine2',
      desc: '',
      args: [],
    );
  }

  /// `Shop Now`
  String get shopNow {
    return Intl.message('Shop Now', name: 'shopNow', desc: '', args: []);
  }

  /// `Deal of the Day`
  String get dealOfTheDay {
    return Intl.message(
      'Deal of the Day',
      name: 'dealOfTheDay',
      desc: '',
      args: [],
    );
  }

  /// `22h 55m 20s remaining`
  String get dealRemainingTime {
    return Intl.message(
      '22h 55m 20s remaining',
      name: 'dealRemainingTime',
      desc: '',
      args: [],
    );
  }

  /// `Trending Products`
  String get trendingProducts {
    return Intl.message(
      'Trending Products',
      name: 'trendingProducts',
      desc: '',
      args: [],
    );
  }

  /// `Last Date 29/02/22`
  String get trendingLastDate {
    return Intl.message(
      'Last Date 29/02/22',
      name: 'trendingLastDate',
      desc: '',
      args: [],
    );
  }

  /// `View all`
  String get viewAll {
    return Intl.message('View all', name: 'viewAll', desc: '', args: []);
  }

  /// `Show more products`
  String get scrollNextTooltip {
    return Intl.message(
      'Show more products',
      name: 'scrollNextTooltip',
      desc: '',
      args: [],
    );
  }

  /// `Special Offers`
  String get specialOffersTitle {
    return Intl.message(
      'Special Offers',
      name: 'specialOffersTitle',
      desc: '',
      args: [],
    );
  }

  /// `We make sure you get the offer you need at best prices`
  String get specialOffersSubtitle {
    return Intl.message(
      'We make sure you get the offer you need at best prices',
      name: 'specialOffersSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Flat and Heels`
  String get flatAndHeelsTitle {
    return Intl.message(
      'Flat and Heels',
      name: 'flatAndHeelsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Stand a chance to get rewarded`
  String get flatAndHeelsSubtitle {
    return Intl.message(
      'Stand a chance to get rewarded',
      name: 'flatAndHeelsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Visit now`
  String get visitNow {
    return Intl.message('Visit now', name: 'visitNow', desc: '', args: []);
  }

  /// `New Arrivals`
  String get newArrivalsTitle {
    return Intl.message(
      'New Arrivals',
      name: 'newArrivalsTitle',
      desc: '',
      args: [],
    );
  }

  /// `Summer’ 25 Collections`
  String get summerCollectionsSubtitle {
    return Intl.message(
      'Summer’ 25 Collections',
      name: 'summerCollectionsSubtitle',
      desc: '',
      args: [],
    );
  }

  /// `Sponsored`
  String get sponsoredTitle {
    return Intl.message(
      'Sponsored',
      name: 'sponsoredTitle',
      desc: '',
      args: [],
    );
  }

  /// `up to 50% Off`
  String get upTo50Off {
    return Intl.message('up to 50% Off', name: 'upTo50Off', desc: '', args: []);
  }

  /// `{percent}%Off`
  String discountOffLabel(int percent) {
    return Intl.message(
      '$percent%Off',
      name: 'discountOffLabel',
      desc: '',
      args: [percent],
    );
  }

  /// `{percent}% off`
  String discountOffSpacedLabel(int percent) {
    return Intl.message(
      '$percent% off',
      name: 'discountOffSpacedLabel',
      desc: '',
      args: [percent],
    );
  }

  /// `{rating} out of 5 stars, {count} reviews`
  String productRatingSemantic(String rating, int count) {
    return Intl.message(
      '$rating out of 5 stars, $count reviews',
      name: 'productRatingSemantic',
      desc: '',
      args: [rating, count],
    );
  }

  /// `Women Printed Kurta`
  String get dealProduct1Title {
    return Intl.message(
      'Women Printed Kurta',
      name: 'dealProduct1Title',
      desc: '',
      args: [],
    );
  }

  /// `Breathable floral cotton kurta designed for everyday comfort.`
  String get dealProduct1Desc {
    return Intl.message(
      'Breathable floral cotton kurta designed for everyday comfort.',
      name: 'dealProduct1Desc',
      desc: '',
      args: [],
    );
  }

  /// `HRX by Hrithik Roshan`
  String get dealProduct2Title {
    return Intl.message(
      'HRX by Hrithik Roshan',
      name: 'dealProduct2Title',
      desc: '',
      args: [],
    );
  }

  /// `Lightweight cushioned sneakers built for active daily wear.`
  String get dealProduct2Desc {
    return Intl.message(
      'Lightweight cushioned sneakers built for active daily wear.',
      name: 'dealProduct2Desc',
      desc: '',
      args: [],
    );
  }

  /// `Philips BHH880/10`
  String get dealProduct3Title {
    return Intl.message(
      'Philips BHH880/10',
      name: 'dealProduct3Title',
      desc: '',
      args: [],
    );
  }

  /// `Hair straightening brush with keratin-infused bristles in black.`
  String get dealProduct3Desc {
    return Intl.message(
      'Hair straightening brush with keratin-infused bristles in black.',
      name: 'dealProduct3Desc',
      desc: '',
      args: [],
    );
  }

  /// `TITAN Men Watch- 1806N`
  String get dealProduct4Title {
    return Intl.message(
      'TITAN Men Watch- 1806N',
      name: 'dealProduct4Title',
      desc: '',
      args: [],
    );
  }

  /// `Classic matte black analog watch crafted for everyday style.`
  String get dealProduct4Desc {
    return Intl.message(
      'Classic matte black analog watch crafted for everyday style.',
      name: 'dealProduct4Desc',
      desc: '',
      args: [],
    );
  }

  /// `IWC Schaffhausen 2021 Pilot's Watch "SIHH 2019" 44mm`
  String get trendingProduct1Title {
    return Intl.message(
      'IWC Schaffhausen 2021 Pilot\'s Watch "SIHH 2019" 44mm',
      name: 'trendingProduct1Title',
      desc: '',
      args: [],
    );
  }

  /// `Labbin White Sneakers For Men and Female`
  String get trendingProduct2Title {
    return Intl.message(
      'Labbin White Sneakers For Men and Female',
      name: 'trendingProduct2Title',
      desc: '',
      args: [],
    );
  }

  /// `Mammon Women's Handbag (Set of 3, Beige)`
  String get trendingProduct3Title {
    return Intl.message(
      'Mammon Women\'s Handbag (Set of 3, Beige)',
      name: 'trendingProduct3Title',
      desc: '',
      args: [],
    );
  }

  /// `Do Bhai Women Wedges Sandal (Butterfly)`
  String get trendingProduct4Title {
    return Intl.message(
      'Do Bhai Women Wedges Sandal (Butterfly)',
      name: 'trendingProduct4Title',
      desc: '',
      args: [],
    );
  }

  /// `Lakme Enrich Matte Lipstick - Shade RM1(4.7gm)`
  String get trendingProduct5Title {
    return Intl.message(
      'Lakme Enrich Matte Lipstick - Shade RM1(4.7gm)',
      name: 'trendingProduct5Title',
      desc: '',
      args: [],
    );
  }

  /// `Loading products...`
  String get homeLoadingLabel {
    return Intl.message(
      'Loading products...',
      name: 'homeLoadingLabel',
      desc: '',
      args: [],
    );
  }

  /// `Could not load home products. Please try again.`
  String get homeErrorMessage {
    return Intl.message(
      'Could not load home products. Please try again.',
      name: 'homeErrorMessage',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get homeRetryButton {
    return Intl.message('Retry', name: 'homeRetryButton', desc: '', args: []);
  }

  /// `No products available right now.`
  String get homeEmptyMessage {
    return Intl.message(
      'No products available right now.',
      name: 'homeEmptyMessage',
      desc: '',
      args: [],
    );
  }

  /// `No products match "{query}"`
  String homeSearchNoResults(String query) {
    return Intl.message(
      'No products match "$query"',
      name: 'homeSearchNoResults',
      desc: '',
      args: [query],
    );
  }

  /// `Clear search`
  String get homeClearSearchAction {
    return Intl.message(
      'Clear search',
      name: 'homeClearSearchAction',
      desc: '',
      args: [],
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
