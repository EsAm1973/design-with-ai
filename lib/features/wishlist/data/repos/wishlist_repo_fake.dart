import '../models/wishlist_data_model.dart';
import '../models/wishlist_product_model.dart';
import 'wishlist_repo.dart';

class WishlistRepoFake implements WishlistRepo {
  const WishlistRepoFake({
    this.simulateError = false,
    this.returnEmpty = false,
    this.delay = Duration.zero,
  });

  static const String avatarAsset = 'assets/images/home_avatar.png';
  static const String productImageAsset = 'assets/images/wishlist_product.png';

  final bool simulateError;
  final bool returnEmpty;
  final Duration delay;

  @override
  Future<WishlistDataModel> fetchWishlistData() async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (simulateError) {
      throw Exception('Failed to load wishlist products');
    }
    if (returnEmpty) {
      return const WishlistDataModel(
        totalItemsLabel: '0',
        avatarAssetPath: avatarAsset,
        products: [],
      );
    }

    return const WishlistDataModel(
      totalItemsLabel: '52,082',
      avatarAssetPath: avatarAsset,
      products: [
        WishlistProductModel(
          id: 'wish-1',
          key: WishlistProductKey.blackWinterHoodie,
          imagePath: productImageAsset,
          price: 499,
          formattedPrice: '₹499',
          rating: 4.0,
          reviewCount: 6890,
          formattedReviewCount: '6,890',
          searchableTerms: [
            'black winter hoodie',
            'hoodie',
            'jacket',
            'winter',
            'هودي شتوي أسود',
            'هودي',
            'جاكيت',
          ],
        ),
        WishlistProductModel(
          id: 'wish-2',
          key: WishlistProductKey.mensStarry,
          imagePath: productImageAsset,
          price: 399,
          formattedPrice: '₹399',
          rating: 4.0,
          reviewCount: 152344,
          formattedReviewCount: '1,52,344',
          searchableTerms: [
            'mens starry',
            'shirt',
            'cotton',
            'قميص رجالي بنقشة نجوم',
            'قميص',
          ],
        ),
        WishlistProductModel(
          id: 'wish-3',
          key: WishlistProductKey.blackDress,
          imagePath: productImageAsset,
          price: 2000,
          formattedPrice: '₹2,000',
          rating: 4.0,
          reviewCount: 523456,
          formattedReviewCount: '5,23,456',
          searchableTerms: [
            'black dress',
            'dress',
            'women',
            'فستان أسود أنيق',
            'فستان',
          ],
        ),
        WishlistProductModel(
          id: 'wish-4',
          key: WishlistProductKey.pinkEmbroideredDress,
          imagePath: productImageAsset,
          price: 1900,
          formattedPrice: '₹1,900',
          rating: 4.0,
          reviewCount: 45678,
          formattedReviewCount: '45,678',
          searchableTerms: [
            'pink embroidered dress',
            'pink',
            'dress',
            'فستان وردي مطرز',
            'فستان',
          ],
        ),
        WishlistProductModel(
          id: 'wish-5',
          key: WishlistProductKey.flareDress,
          imagePath: productImageAsset,
          price: 1990,
          formattedPrice: '₹1,990',
          rating: 4.0,
          reviewCount: 335566,
          formattedReviewCount: '3,35,566',
          searchableTerms: [
            'flare dress',
            'floral',
            'midi',
            'فستان فلير مشجر',
            'فستان',
          ],
        ),
        WishlistProductModel(
          id: 'wish-6',
          key: WishlistProductKey.denimDress,
          imagePath: productImageAsset,
          price: 999,
          formattedPrice: '₹999',
          rating: 4.0,
          reviewCount: 27344,
          formattedReviewCount: '27,344',
          searchableTerms: [
            'denim dress',
            'denim',
            'blue',
            'طقم دينم أزرق',
            'دينم',
          ],
        ),
        WishlistProductModel(
          id: 'wish-7',
          key: WishlistProductKey.jordanStay,
          imagePath: productImageAsset,
          price: 4999,
          formattedPrice: '₹4,999',
          rating: 3.0,
          reviewCount: 1023456,
          formattedReviewCount: '10,23,456',
          searchableTerms: [
            'jordan stay',
            'air jordan',
            'shoes',
            'sneakers',
            'حذاء جوردن ستاي',
            'حذاء',
          ],
        ),
        WishlistProductModel(
          id: 'wish-8',
          key: WishlistProductKey.realme7,
          imagePath: productImageAsset,
          price: 3499,
          formattedPrice: '₹3,499',
          rating: 4.0,
          reviewCount: 344567,
          formattedReviewCount: '3,44,567',
          searchableTerms: [
            'realme 7',
            'phone',
            'smartphone',
            'ريلمي 7',
            'هاتف',
          ],
        ),
        WishlistProductModel(
          id: 'wish-9',
          key: WishlistProductKey.sonyPs4,
          imagePath: productImageAsset,
          price: 1999,
          formattedPrice: '₹1,999',
          rating: 3.0,
          reviewCount: 835566,
          formattedReviewCount: '8,35,566',
          searchableTerms: [
            'sony ps4',
            'console',
            'games',
            'سوني بلايستيشن 4',
            'بلايستيشن',
          ],
        ),
        WishlistProductModel(
          id: 'wish-10',
          key: WishlistProductKey.blackJacket12,
          imagePath: productImageAsset,
          price: 2999,
          formattedPrice: '₹2,999',
          rating: 4.0,
          reviewCount: 223569,
          formattedReviewCount: '2,23,569',
          searchableTerms: [
            'black jacket 12',
            'jacket',
            'warm',
            'جاكيت أسود مبطن',
            'جاكيت',
          ],
        ),
        WishlistProductModel(
          id: 'wish-11',
          key: WishlistProductKey.d7200Camera,
          imagePath: productImageAsset,
          price: 26999,
          formattedPrice: '₹26,999',
          rating: 4.0,
          reviewCount: 67456,
          formattedReviewCount: '67,456',
          searchableTerms: [
            'd7200 digital camera',
            'nikon',
            'camera',
            'كاميرا نيكون d7200',
            'كاميرا',
          ],
        ),
        WishlistProductModel(
          id: 'wish-12',
          key: WishlistProductKey.mensBoysShoes,
          imagePath: productImageAsset,
          price: 999,
          formattedPrice: '₹999',
          rating: 5.0,
          reviewCount: 1345678,
          formattedReviewCount: '13,45,678',
          searchableTerms: [
            'mens and boys shoes',
            'derby',
            'formal shoes',
            'حذاء رسمي بني رجالي',
            'حذاء رسمي',
          ],
        ),
        WishlistProductModel(
          id: 'wish-13',
          key: WishlistProductKey.muscleBlaze,
          imagePath: productImageAsset,
          price: 3900,
          formattedPrice: '₹3,900',
          rating: 3.0,
          reviewCount: 135566,
          formattedReviewCount: '1,35,566',
          searchableTerms: [
            'muscle blaze',
            'protein',
            'nutrition',
            'مصل بليز بروتين',
            'بروتين',
          ],
        ),
        WishlistProductModel(
          id: 'wish-14',
          key: WishlistProductKey.hotChocolate,
          imagePath: productImageAsset,
          price: 200,
          formattedPrice: '₹200',
          rating: 4.0,
          reviewCount: 623569,
          formattedReviewCount: '6,23,569',
          searchableTerms: [
            'hot chocolate',
            'ashwagandha',
            'هوت شوكليت أشواغاندا',
            'شوكولاتة',
          ],
        ),
      ],
    );
  }
}
