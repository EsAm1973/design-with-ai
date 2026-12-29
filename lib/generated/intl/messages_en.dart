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

  static String m0(percent) => "${percent}%Off";

  static String m1(percent) => "${percent}% off";

  static String m2(id) => "ID: ${id}";

  static String m3(query) => "No products match \"${query}\"";

  static String m4(current, total) => "Step ${current} of ${total}";

  static String m5(rating, count) =>
      "${rating} out of 5 stars, ${count} reviews";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "accountAlreadyExistsError": MessageLookupByLibrary.simpleMessage(
      "An account with this email or username already exists.",
    ),
    "allFeatured": MessageLookupByLibrary.simpleMessage("All Featured"),
    "alreadyHaveAccount": MessageLookupByLibrary.simpleMessage(
      "I Already Have an Account",
    ),
    "appName": MessageLookupByLibrary.simpleMessage("Stylish"),
    "backTooltip": MessageLookupByLibrary.simpleMessage("Back"),
    "categoryBeauty": MessageLookupByLibrary.simpleMessage("Beauty"),
    "categoryFashion": MessageLookupByLibrary.simpleMessage("Fashion"),
    "categoryGifts": MessageLookupByLibrary.simpleMessage("Gifts"),
    "categoryKids": MessageLookupByLibrary.simpleMessage("Kids"),
    "categoryMens": MessageLookupByLibrary.simpleMessage("Mens"),
    "categoryWomens": MessageLookupByLibrary.simpleMessage("Womens"),
    "clearSearchTooltip": MessageLookupByLibrary.simpleMessage("Clear search"),
    "comingSoonMessage": MessageLookupByLibrary.simpleMessage(
      "This screen is under construction.",
    ),
    "comingSoonTitle": MessageLookupByLibrary.simpleMessage("Coming Soon"),
    "confirmPasswordHint": MessageLookupByLibrary.simpleMessage(
      "Confirm Password",
    ),
    "confirmPasswordRequiredError": MessageLookupByLibrary.simpleMessage(
      "Please confirm your password",
    ),
    "continueWithApple": MessageLookupByLibrary.simpleMessage(
      "Continue with Apple",
    ),
    "continueWithFacebook": MessageLookupByLibrary.simpleMessage(
      "Continue with Facebook",
    ),
    "continueWithGoogle": MessageLookupByLibrary.simpleMessage(
      "Continue with Google",
    ),
    "createAccountButton": MessageLookupByLibrary.simpleMessage(
      "Create Account",
    ),
    "createAnAccount": MessageLookupByLibrary.simpleMessage(
      "Create An Account",
    ),
    "dealOfTheDay": MessageLookupByLibrary.simpleMessage("Deal of the Day"),
    "dealProduct1Desc": MessageLookupByLibrary.simpleMessage(
      "Breathable floral cotton kurta designed for everyday comfort.",
    ),
    "dealProduct1Title": MessageLookupByLibrary.simpleMessage(
      "Women Printed Kurta",
    ),
    "dealProduct2Desc": MessageLookupByLibrary.simpleMessage(
      "Lightweight cushioned sneakers built for active daily wear.",
    ),
    "dealProduct2Title": MessageLookupByLibrary.simpleMessage(
      "HRX by Hrithik Roshan",
    ),
    "dealProduct3Desc": MessageLookupByLibrary.simpleMessage(
      "Hair straightening brush with keratin-infused bristles in black.",
    ),
    "dealProduct3Title": MessageLookupByLibrary.simpleMessage(
      "Philips BHH880/10",
    ),
    "dealProduct4Desc": MessageLookupByLibrary.simpleMessage(
      "Classic matte black analog watch crafted for everyday style.",
    ),
    "dealProduct4Title": MessageLookupByLibrary.simpleMessage(
      "TITAN Men Watch- 1806N",
    ),
    "dealRemainingTime": MessageLookupByLibrary.simpleMessage(
      "22h 55m 20s remaining",
    ),
    "discountOffLabel": m0,
    "discountOffSpacedLabel": m1,
    "emailRequiredError": MessageLookupByLibrary.simpleMessage(
      "Email address is required",
    ),
    "enterEmailHint": MessageLookupByLibrary.simpleMessage(
      "Enter your email address",
    ),
    "entityIdLabel": m2,
    "filterLabel": MessageLookupByLibrary.simpleMessage("Filter"),
    "flatAndHeelsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Stand a chance to get rewarded",
    ),
    "flatAndHeelsTitle": MessageLookupByLibrary.simpleMessage("Flat and Heels"),
    "forgotPassword": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "forgotPasswordGenericError": MessageLookupByLibrary.simpleMessage(
      "Unable to send reset instructions. Please try again.",
    ),
    "forgotPasswordHeading": MessageLookupByLibrary.simpleMessage(
      "Forgot\npassword?",
    ),
    "forgotPasswordNoticeMessage": MessageLookupByLibrary.simpleMessage(
      " We will send you a message to set or reset your new password",
    ),
    "forgotPasswordNoticeStar": MessageLookupByLibrary.simpleMessage("*"),
    "forgotPasswordSuccessMessage": MessageLookupByLibrary.simpleMessage(
      "If this email is registered, you will receive a reset link.",
    ),
    "forgotPasswordTitle": MessageLookupByLibrary.simpleMessage(
      "Forgot Password",
    ),
    "hidePasswordTooltip": MessageLookupByLibrary.simpleMessage(
      "Hide password",
    ),
    "homeClearSearchAction": MessageLookupByLibrary.simpleMessage(
      "Clear search",
    ),
    "homeEmptyMessage": MessageLookupByLibrary.simpleMessage(
      "No products available right now.",
    ),
    "homeErrorMessage": MessageLookupByLibrary.simpleMessage(
      "Could not load home products. Please try again.",
    ),
    "homeLoadingLabel": MessageLookupByLibrary.simpleMessage(
      "Loading products...",
    ),
    "homeRetryButton": MessageLookupByLibrary.simpleMessage("Retry"),
    "homeSearchNoResults": m3,
    "homeTitle": MessageLookupByLibrary.simpleMessage("Home"),
    "invalidEmailError": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email address",
    ),
    "loginButton": MessageLookupByLibrary.simpleMessage("Login"),
    "loginGenericError": MessageLookupByLibrary.simpleMessage(
      "Unable to sign in. Please check your credentials and try again.",
    ),
    "loginTitle": MessageLookupByLibrary.simpleMessage("Welcome\nBack!"),
    "menuTitle": MessageLookupByLibrary.simpleMessage("Menu"),
    "navCart": MessageLookupByLibrary.simpleMessage("Cart"),
    "navHome": MessageLookupByLibrary.simpleMessage("Home"),
    "navSearch": MessageLookupByLibrary.simpleMessage("Search"),
    "navSetting": MessageLookupByLibrary.simpleMessage("Setting"),
    "navWishlist": MessageLookupByLibrary.simpleMessage("Wishlist"),
    "newArrivalsTitle": MessageLookupByLibrary.simpleMessage("New Arrivals"),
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
    "onboardingStepSemantic": m4,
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
    "passwordsDoNotMatchError": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "productRatingSemantic": m5,
    "profileTitle": MessageLookupByLibrary.simpleMessage("Profile"),
    "promoOfferLine1": MessageLookupByLibrary.simpleMessage("Now in (product)"),
    "promoOfferLine2": MessageLookupByLibrary.simpleMessage("All colours"),
    "promoOfferTitle": MessageLookupByLibrary.simpleMessage("50-40% OFF"),
    "scrollNextTooltip": MessageLookupByLibrary.simpleMessage(
      "Show more products",
    ),
    "searchAnyProductHint": MessageLookupByLibrary.simpleMessage(
      "Search any Product..",
    ),
    "shopNow": MessageLookupByLibrary.simpleMessage("Shop Now"),
    "showPasswordTooltip": MessageLookupByLibrary.simpleMessage(
      "Show password",
    ),
    "signUp": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "signUpGenericError": MessageLookupByLibrary.simpleMessage(
      "Unable to create your account. Please try again.",
    ),
    "signUpHeading": MessageLookupByLibrary.simpleMessage("Create an\naccount"),
    "signUpTermsHighlight": MessageLookupByLibrary.simpleMessage("Register"),
    "signUpTermsPrefix": MessageLookupByLibrary.simpleMessage(
      "By clicking the ",
    ),
    "signUpTermsSuffix": MessageLookupByLibrary.simpleMessage(
      " button, you agree to the public offer",
    ),
    "signUpTitle": MessageLookupByLibrary.simpleMessage("Sign Up"),
    "sortLabel": MessageLookupByLibrary.simpleMessage("Sort"),
    "specialOffersSubtitle": MessageLookupByLibrary.simpleMessage(
      "We make sure you get the offer you need at best prices",
    ),
    "specialOffersTitle": MessageLookupByLibrary.simpleMessage(
      "Special Offers",
    ),
    "sponsoredTitle": MessageLookupByLibrary.simpleMessage("Sponsored"),
    "submitButton": MessageLookupByLibrary.simpleMessage("Submit"),
    "summerCollectionsSubtitle": MessageLookupByLibrary.simpleMessage(
      "Summer’ 25 Collections",
    ),
    "trendingLastDate": MessageLookupByLibrary.simpleMessage(
      "Last Date 29/02/22",
    ),
    "trendingProduct1Title": MessageLookupByLibrary.simpleMessage(
      "IWC Schaffhausen 2021 Pilot\'s Watch \"SIHH 2019\" 44mm",
    ),
    "trendingProduct2Title": MessageLookupByLibrary.simpleMessage(
      "Labbin White Sneakers For Men and Female",
    ),
    "trendingProduct3Title": MessageLookupByLibrary.simpleMessage(
      "Mammon Women\'s Handbag (Set of 3, Beige)",
    ),
    "trendingProduct4Title": MessageLookupByLibrary.simpleMessage(
      "Do Bhai Women Wedges Sandal (Butterfly)",
    ),
    "trendingProduct5Title": MessageLookupByLibrary.simpleMessage(
      "Lakme Enrich Matte Lipstick - Shade RM1(4.7gm)",
    ),
    "trendingProducts": MessageLookupByLibrary.simpleMessage(
      "Trending Products",
    ),
    "upTo50Off": MessageLookupByLibrary.simpleMessage("up to 50% Off"),
    "usernameOrEmailHint": MessageLookupByLibrary.simpleMessage(
      "Username or Email",
    ),
    "usernameOrEmailRequiredError": MessageLookupByLibrary.simpleMessage(
      "Username or email is required",
    ),
    "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
    "visitNow": MessageLookupByLibrary.simpleMessage("Visit now"),
    "voiceSearchTooltip": MessageLookupByLibrary.simpleMessage("Voice search"),
    "welcomeGetStarted": MessageLookupByLibrary.simpleMessage("Get Started"),
    "welcomeHeadline": MessageLookupByLibrary.simpleMessage(
      "You want Authentic, here you go!",
    ),
    "welcomeSubtitle": MessageLookupByLibrary.simpleMessage(
      "Find it here, buy it now!",
    ),
  };
}
