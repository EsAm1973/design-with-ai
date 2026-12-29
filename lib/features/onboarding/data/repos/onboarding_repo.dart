import '../models/onboarding_item_model.dart';

abstract class OnboardingRepo {
  List<OnboardingItemModel> getOnboardingItems();
}
