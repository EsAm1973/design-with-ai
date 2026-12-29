import '../../../../generated/l10n.dart';
import '../../data/models/home_category_model.dart';
import '../../data/models/home_product_model.dart';

extension HomeCategoryLocalization on HomeCategoryType {
  String localizedLabel(S s) => switch (this) {
    HomeCategoryType.beauty => s.categoryBeauty,
    HomeCategoryType.fashion => s.categoryFashion,
    HomeCategoryType.kids => s.categoryKids,
    HomeCategoryType.mens => s.categoryMens,
    HomeCategoryType.womens => s.categoryWomens,
    HomeCategoryType.gifts => s.categoryGifts,
  };
}

extension HomeProductLocalization on HomeProductKey {
  String localizedTitle(S s) => switch (this) {
    HomeProductKey.dealKurta => s.dealProduct1Title,
    HomeProductKey.dealSneakers => s.dealProduct2Title,
    HomeProductKey.dealHairBrush => s.dealProduct3Title,
    HomeProductKey.dealWatch => s.dealProduct4Title,
    HomeProductKey.trendingPilotWatch => s.trendingProduct1Title,
    HomeProductKey.trendingWhiteSneakers => s.trendingProduct2Title,
    HomeProductKey.trendingHandbag => s.trendingProduct3Title,
    HomeProductKey.trendingWedges => s.trendingProduct4Title,
    HomeProductKey.trendingLipstick => s.trendingProduct5Title,
  };

  String? localizedDescription(S s) => switch (this) {
    HomeProductKey.dealKurta => s.dealProduct1Desc,
    HomeProductKey.dealSneakers => s.dealProduct2Desc,
    HomeProductKey.dealHairBrush => s.dealProduct3Desc,
    HomeProductKey.dealWatch => s.dealProduct4Desc,
    HomeProductKey.trendingPilotWatch ||
    HomeProductKey.trendingWhiteSneakers ||
    HomeProductKey.trendingHandbag ||
    HomeProductKey.trendingWedges ||
    HomeProductKey.trendingLipstick => null,
  };
}
