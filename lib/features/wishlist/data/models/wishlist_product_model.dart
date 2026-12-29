enum WishlistProductKey {
  blackWinterHoodie,
  mensStarry,
  blackDress,
  pinkEmbroideredDress,
  flareDress,
  denimDress,
  jordanStay,
  realme7,
  sonyPs4,
  blackJacket12,
  d7200Camera,
  mensBoysShoes,
  muscleBlaze,
  hotChocolate,
}

class WishlistProductModel {
  const WishlistProductModel({
    required this.id,
    required this.key,
    required this.imagePath,
    required this.price,
    required this.formattedPrice,
    required this.rating,
    required this.reviewCount,
    required this.formattedReviewCount,
    required this.searchableTerms,
  });

  final String id;
  final WishlistProductKey key;
  final String imagePath;
  final int price;
  final String formattedPrice;
  final double rating;
  final int reviewCount;
  final String formattedReviewCount;
  final List<String> searchableTerms;

  bool matchesQuery(String normalizedQuery) {
    if (normalizedQuery.isEmpty) return true;
    for (final term in searchableTerms) {
      if (term.toLowerCase().contains(normalizedQuery)) {
        return true;
      }
    }
    return false;
  }
}
