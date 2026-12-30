import 'similar_product_model.dart';

enum ProductDetailsKey { nikeSneakers }

class ProductDetailsModel {
  const ProductDetailsModel({
    required this.id,
    required this.key,
    required this.images,
    required this.availableSizes,
    required this.defaultSize,
    required this.rating,
    required this.reviewCount,
    required this.formattedReviewCount,
    required this.currentPrice,
    required this.formattedCurrentPrice,
    required this.oldPrice,
    required this.formattedOldPrice,
    required this.discountPercent,
    required this.similarItemsCountLabel,
    required this.similarProducts,
  });

  final String id;
  final ProductDetailsKey key;
  final List<String> images;
  final List<String> availableSizes;
  final String defaultSize;
  final double rating;
  final int reviewCount;
  final String formattedReviewCount;
  final int currentPrice;
  final String formattedCurrentPrice;
  final int oldPrice;
  final String formattedOldPrice;
  final int discountPercent;
  final String similarItemsCountLabel;
  final List<SimilarProductModel> similarProducts;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductDetailsModel &&
        other.id == id &&
        other.key == key &&
        _listEquals(other.images, images) &&
        _listEquals(other.availableSizes, availableSizes) &&
        other.defaultSize == defaultSize &&
        other.rating == rating &&
        other.reviewCount == reviewCount &&
        other.formattedReviewCount == formattedReviewCount &&
        other.currentPrice == currentPrice &&
        other.formattedCurrentPrice == formattedCurrentPrice &&
        other.oldPrice == oldPrice &&
        other.formattedOldPrice == formattedOldPrice &&
        other.discountPercent == discountPercent &&
        other.similarItemsCountLabel == similarItemsCountLabel &&
        _listEquals(other.similarProducts, similarProducts);
  }

  @override
  int get hashCode => Object.hash(
    id,
    key,
    Object.hashAll(images),
    Object.hashAll(availableSizes),
    defaultSize,
    rating,
    reviewCount,
    formattedReviewCount,
    currentPrice,
    formattedCurrentPrice,
    oldPrice,
    formattedOldPrice,
    discountPercent,
    similarItemsCountLabel,
    Object.hashAll(similarProducts),
  );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
