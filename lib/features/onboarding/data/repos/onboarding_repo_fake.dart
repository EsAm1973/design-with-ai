import '../models/onboarding_item_model.dart';
import 'onboarding_repo.dart';

class OnboardingRepoFake implements OnboardingRepo {
  const OnboardingRepoFake();

  @override
  List<OnboardingItemModel> getOnboardingItems() => const [
    OnboardingItemModel(
      type: OnboardingSlideType.chooseProducts,
      imagePath: 'assets/images/onboarding_choose_products.png',
      imageWidth: 300,
      imageHeight: 300,
      cacheWidth: 900,
      cacheHeight: 900,
    ),
    OnboardingItemModel(
      type: OnboardingSlideType.makePayment,
      imagePath: 'assets/images/onboarding_make_payment.png',
      imageWidth: 350,
      imageHeight: 233.33,
      cacheWidth: 1050,
      cacheHeight: 700,
    ),
    OnboardingItemModel(
      type: OnboardingSlideType.getYourOrder,
      imagePath: 'assets/images/onboarding_get_order.png',
      imageWidth: 350,
      imageHeight: 350,
      cacheWidth: 1050,
      cacheHeight: 1050,
    ),
  ];
}
