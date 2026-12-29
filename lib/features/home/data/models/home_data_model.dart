import 'home_category_model.dart';
import 'home_product_model.dart';
import 'home_promo_banner_model.dart';

class HomeDataModel {
  const HomeDataModel({
    required this.categories,
    required this.promoBanners,
    required this.dealProducts,
    required this.trendingProducts,
    required this.avatarAssetPath,
    required this.specialOffersAssetPath,
    required this.flatHeelsGlitterAssetPath,
    required this.flatHeelsShoesAssetPath,
    required this.summerSaleAssetPath,
    required this.sponsoredAssetPath,
  });

  final List<HomeCategoryModel> categories;
  final List<HomePromoBannerModel> promoBanners;
  final List<HomeProductModel> dealProducts;
  final List<HomeProductModel> trendingProducts;
  final String avatarAssetPath;
  final String specialOffersAssetPath;
  final String flatHeelsGlitterAssetPath;
  final String flatHeelsShoesAssetPath;
  final String summerSaleAssetPath;
  final String sponsoredAssetPath;

  bool get isEmpty =>
      categories.isEmpty && dealProducts.isEmpty && trendingProducts.isEmpty;
}
