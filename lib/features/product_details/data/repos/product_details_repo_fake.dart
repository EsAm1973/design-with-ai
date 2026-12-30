import '../models/product_details_model.dart';
import '../models/similar_product_model.dart';
import 'product_details_repo.dart';

class ProductDetailsRepoFake implements ProductDetailsRepo {
  const ProductDetailsRepoFake({
    this.simulateError = false,
    this.returnEmpty = false,
    this.delay = Duration.zero,
  });

  static const String sneakerImage1 = 'assets/images/product_sneaker_1.jpg';
  static const String sneakerImage2 = 'assets/images/product_sneaker_2.jpg';
  static const String sneakerImage3 = 'assets/images/product_sneaker_3.jpg';
  static const String sneakerImage4 = 'assets/images/product_sneaker_4.jpg';
  static const String sneakerImage5 = 'assets/images/product_sneaker_5.jpg';

  static const String similarImage1 = 'assets/images/product_similar_1.jpg';
  static const String similarImage2 = 'assets/images/product_similar_2.jpg';
  static const String similarImage3 = 'assets/images/product_similar_3.jpg';
  static const String similarImage4 = 'assets/images/product_similar_4.jpg';

  static const List<String> defaultGalleryImages = [
    sneakerImage1,
    sneakerImage2,
    sneakerImage3,
    sneakerImage4,
    sneakerImage5,
  ];

  final bool simulateError;
  final bool returnEmpty;
  final Duration delay;

  @override
  Future<ProductDetailsModel?> fetchProductDetails({String? productId}) async {
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }
    if (simulateError) {
      throw Exception('Failed to load product details');
    }
    if (returnEmpty) {
      return null;
    }

    return ProductDetailsModel(
      id: (productId != null && productId.isNotEmpty)
          ? productId
          : 'nike-sneakers-1',
      key: ProductDetailsKey.nikeSneakers,
      images: defaultGalleryImages,
      availableSizes: const ['6 UK', '7 UK', '8 UK', '9 UK', '10 UK'],
      defaultSize: '7 UK',
      rating: 4.5,
      reviewCount: 56890,
      formattedReviewCount: '56,890',
      currentPrice: 1500,
      formattedCurrentPrice: '₹1,500',
      oldPrice: 2999,
      formattedOldPrice: '₹2,999',
      discountPercent: 50,
      similarItemsCountLabel: '282',
      similarProducts: const [
        SimilarProductModel(
          id: 'similar-1',
          key: SimilarProductKey.retroLowBlack,
          imagePath: similarImage1,
          price: 1900,
          formattedPrice: '₹1,900',
          rating: 4.5,
          reviewCount: 46890,
          formattedReviewCount: '46,890',
        ),
        SimilarProductModel(
          id: 'similar-2',
          key: SimilarProductKey.midPeachMocha,
          imagePath: similarImage2,
          price: 1900,
          formattedPrice: '₹1,900',
          rating: 4.5,
          reviewCount: 256890,
          formattedReviewCount: '2,56,890',
        ),
        SimilarProductModel(
          id: 'similar-3',
          key: SimilarProductKey.lowBasketball,
          imagePath: similarImage3,
          price: 1900,
          formattedPrice: '₹1,900',
          rating: 4.5,
          reviewCount: 156890,
          formattedReviewCount: '1,56,890',
        ),
        SimilarProductModel(
          id: 'similar-4',
          key: SimilarProductKey.hyperRoyal,
          imagePath: similarImage4,
          price: 1500,
          formattedPrice: '₹1,500',
          rating: 4.5,
          reviewCount: 96890,
          formattedReviewCount: '96,890',
        ),
      ],
    );
  }
}
