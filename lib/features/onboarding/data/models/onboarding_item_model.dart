enum OnboardingSlideType { chooseProducts, makePayment, getYourOrder }

class OnboardingItemModel {
  const OnboardingItemModel({
    required this.type,
    required this.imagePath,
    required this.imageWidth,
    required this.imageHeight,
    required this.cacheWidth,
    required this.cacheHeight,
  });

  final OnboardingSlideType type;
  final String imagePath;
  final double imageWidth;
  final double imageHeight;
  final int cacheWidth;
  final int cacheHeight;
}
