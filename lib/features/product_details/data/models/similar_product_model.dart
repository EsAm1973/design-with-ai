enum SimilarProductKey {
  retroLowBlack,
  midPeachMocha,
  lowBasketball,
  hyperRoyal,
}

class SimilarProductModel {
  const SimilarProductModel({
    required this.id,
    required this.key,
    required this.imagePath,
    required this.price,
    required this.formattedPrice,
    required this.rating,
    required this.reviewCount,
    required this.formattedReviewCount,
  });

  final String id;
  final SimilarProductKey key;
  final String imagePath;
  final int price;
  final String formattedPrice;
  final double rating;
  final int reviewCount;
  final String formattedReviewCount;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SimilarProductModel &&
        other.id == id &&
        other.key == key &&
        other.imagePath == imagePath &&
        other.price == price &&
        other.formattedPrice == formattedPrice &&
        other.rating == rating &&
        other.reviewCount == reviewCount &&
        other.formattedReviewCount == formattedReviewCount;
  }

  @override
  int get hashCode => Object.hash(
    id,
    key,
    imagePath,
    price,
    formattedPrice,
    rating,
    reviewCount,
    formattedReviewCount,
  );
}
