import '../models/home_category_model.dart';
import '../models/home_data_model.dart';
import '../models/home_product_model.dart';
import '../models/home_promo_banner_model.dart';
import 'home_repo.dart';

class HomeRepoFake implements HomeRepo {
  const HomeRepoFake({
    this.simulateError = false,
    this.returnEmpty = false,
    this.delay = Duration.zero,
  });

  static const String avatarAsset = 'assets/images/home_avatar.png';
  static const String categorySampleAsset =
      'assets/images/home_category_sample.png';
  static const String heroBannerAsset = 'assets/images/home_hero_banner.jpg';
  static const String dealProductAsset = 'assets/images/home_deal_product.jpg';
  static const String specialOffersAsset =
      'assets/images/home_special_offers.png';
  static const String flatHeelsGlitterAsset =
      'assets/images/home_flat_heels_glitter.png';
  static const String flatHeelsShoesAsset =
      'assets/images/home_flat_heels_shoes.png';
  static const String trendingProductAsset =
      'assets/images/home_trending_product.jpg';
  static const String summerSaleAsset = 'assets/images/home_summer_sale.jpg';
  static const String sponsoredAsset =
      'assets/images/home_sponsored_banner.jpg';

  final bool simulateError;
  final bool returnEmpty;
  final Duration delay;

  @override
  Future<HomeDataModel> fetchHomeData() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (simulateError) {
      throw Exception('Failed to load home data');
    }
    if (returnEmpty) {
      return const HomeDataModel(
        categories: [],
        promoBanners: [],
        dealProducts: [],
        trendingProducts: [],
        avatarAssetPath: avatarAsset,
        specialOffersAssetPath: specialOffersAsset,
        flatHeelsGlitterAssetPath: flatHeelsGlitterAsset,
        flatHeelsShoesAssetPath: flatHeelsShoesAsset,
        summerSaleAssetPath: summerSaleAsset,
        sponsoredAssetPath: sponsoredAsset,
      );
    }

    return const HomeDataModel(
      categories: [
        HomeCategoryModel(
          id: 'cat-beauty',
          type: HomeCategoryType.beauty,
          imagePath: categorySampleAsset,
        ),
        HomeCategoryModel(
          id: 'cat-fashion',
          type: HomeCategoryType.fashion,
          imagePath: categorySampleAsset,
        ),
        HomeCategoryModel(
          id: 'cat-kids',
          type: HomeCategoryType.kids,
          imagePath: categorySampleAsset,
        ),
        HomeCategoryModel(
          id: 'cat-mens',
          type: HomeCategoryType.mens,
          imagePath: categorySampleAsset,
        ),
        HomeCategoryModel(
          id: 'cat-womens',
          type: HomeCategoryType.womens,
          imagePath: categorySampleAsset,
        ),
        HomeCategoryModel(
          id: 'cat-gifts',
          type: HomeCategoryType.gifts,
          imagePath: categorySampleAsset,
        ),
      ],
      promoBanners: [
        HomePromoBannerModel(id: 'promo-1', imagePath: heroBannerAsset),
        HomePromoBannerModel(id: 'promo-2', imagePath: heroBannerAsset),
        HomePromoBannerModel(id: 'promo-3', imagePath: heroBannerAsset),
      ],
      dealProducts: [
        HomeProductModel(
          id: 'deal-1',
          key: HomeProductKey.dealKurta,
          imagePath: dealProductAsset,
          cacheWidth: 340,
          cacheHeight: 248,
          currentPrice: 1500,
          oldPrice: 2499,
          discountPercent: 40,
          rating: 4.0,
          reviewCount: 56890,
          searchableTerms: [
            'women printed kurta',
            'kurta',
            'floral cotton',
            'كورتا نسائي مطبوع',
            'كورتا',
            'قطن',
          ],
        ),
        HomeProductModel(
          id: 'deal-2',
          key: HomeProductKey.dealSneakers,
          imagePath: dealProductAsset,
          cacheWidth: 340,
          cacheHeight: 248,
          currentPrice: 2499,
          oldPrice: 4999,
          discountPercent: 50,
          rating: 4.0,
          reviewCount: 344567,
          searchableTerms: [
            'hrx by hrithik roshan',
            'hrx',
            'sneakers',
            'shoes',
            'حذاء رياضي hrx',
            'حذاء رياضي',
          ],
        ),
        HomeProductModel(
          id: 'deal-3',
          key: HomeProductKey.dealHairBrush,
          imagePath: dealProductAsset,
          cacheWidth: 340,
          cacheHeight: 248,
          currentPrice: 999,
          oldPrice: 1999,
          discountPercent: 50,
          rating: 4.0,
          reviewCount: 646776,
          searchableTerms: [
            'philips bhh880/10',
            'philips',
            'hair straightening brush',
            'فرشاة فرد الشعر فيليبس',
            'فيليبس',
            'شعر',
          ],
        ),
        HomeProductModel(
          id: 'deal-4',
          key: HomeProductKey.dealWatch,
          imagePath: dealProductAsset,
          cacheWidth: 340,
          cacheHeight: 248,
          currentPrice: 1500,
          oldPrice: 3500,
          discountPercent: 60,
          rating: 4.0,
          reviewCount: 15007,
          searchableTerms: [
            'titan men watch 1806n',
            'titan',
            'watch',
            'ساعة رجالي تيتان',
            'ساعة',
            'تيتان',
          ],
        ),
      ],
      trendingProducts: [
        HomeProductModel(
          id: 'trend-1',
          key: HomeProductKey.trendingPilotWatch,
          imagePath: trendingProductAsset,
          cacheWidth: 284,
          cacheHeight: 200,
          currentPrice: 650,
          oldPrice: 1599,
          discountPercent: 60,
          searchableTerms: [
            'iwc schaffhausen pilot watch sihh 2019 44mm',
            'iwc',
            'watch',
            'ساعة طيار iwc شافهاوزن',
            'ساعة',
          ],
        ),
        HomeProductModel(
          id: 'trend-2',
          key: HomeProductKey.trendingWhiteSneakers,
          imagePath: trendingProductAsset,
          cacheWidth: 284,
          cacheHeight: 200,
          currentPrice: 650,
          oldPrice: 1250,
          discountPercent: 70,
          searchableTerms: [
            'labbin white sneakers men female',
            'labbin',
            'sneakers',
            'حذاء لابين أبيض',
            'حذاء',
          ],
        ),
        HomeProductModel(
          id: 'trend-3',
          key: HomeProductKey.trendingHandbag,
          imagePath: trendingProductAsset,
          cacheWidth: 284,
          cacheHeight: 200,
          currentPrice: 750,
          oldPrice: 1999,
          discountPercent: 60,
          searchableTerms: [
            'mammon women handbag beige',
            'mammon',
            'handbag',
            'حقيبة يد نسائية مامون',
            'حقيبة',
          ],
        ),
        HomeProductModel(
          id: 'trend-4',
          key: HomeProductKey.trendingWedges,
          imagePath: trendingProductAsset,
          cacheWidth: 284,
          cacheHeight: 200,
          currentPrice: 750,
          oldPrice: 1499,
          discountPercent: 50,
          searchableTerms: [
            'do bhai women wedges sandal butterfly',
            'sandal',
            'wedges',
            'صندل نسائي بكعب عريض',
            'صندل',
          ],
        ),
        HomeProductModel(
          id: 'trend-5',
          key: HomeProductKey.trendingLipstick,
          imagePath: trendingProductAsset,
          cacheWidth: 284,
          cacheHeight: 200,
          currentPrice: 950,
          oldPrice: 1990,
          discountPercent: 60,
          searchableTerms: [
            'lakme enrich matte lipstick rm1',
            'lakme',
            'lipstick',
            'أحمر شفاه لاكمي مطفي',
            'أحمر شفاه',
          ],
        ),
      ],
      avatarAssetPath: avatarAsset,
      specialOffersAssetPath: specialOffersAsset,
      flatHeelsGlitterAssetPath: flatHeelsGlitterAsset,
      flatHeelsShoesAssetPath: flatHeelsShoesAsset,
      summerSaleAssetPath: summerSaleAsset,
      sponsoredAssetPath: sponsoredAsset,
    );
  }
}
