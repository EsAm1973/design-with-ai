import '../../../../generated/l10n.dart';
import '../../data/models/product_details_model.dart';
import '../../data/models/similar_product_model.dart';

extension ProductDetailsLocalization on ProductDetailsKey {
  String localizedTitle(S s) => switch (this) {
    ProductDetailsKey.nikeSneakers => s.productNikeSneakersTitle,
  };

  String localizedSubtitle(S s) => switch (this) {
    ProductDetailsKey.nikeSneakers => s.productNikeSneakersSubtitle,
  };

  String localizedDescription(S s) => switch (this) {
    ProductDetailsKey.nikeSneakers => s.productNikeSneakersDescription,
  };
}

extension SimilarProductLocalization on SimilarProductKey {
  String localizedTitle(S s) => switch (this) {
    SimilarProductKey.retroLowBlack ||
    SimilarProductKey.midPeachMocha ||
    SimilarProductKey.lowBasketball ||
    SimilarProductKey.hyperRoyal => s.productNikeSneakersTitle,
  };

  String localizedDescription(S s) => switch (this) {
    SimilarProductKey.retroLowBlack => s.similarProduct1Desc,
    SimilarProductKey.midPeachMocha => s.similarProduct2Desc,
    SimilarProductKey.lowBasketball => s.similarProduct3Desc,
    SimilarProductKey.hyperRoyal => s.similarProduct4Desc,
  };
}
