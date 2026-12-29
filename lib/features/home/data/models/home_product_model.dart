enum HomeProductKey {
  dealKurta,
  dealSneakers,
  dealHairBrush,
  dealWatch,
  trendingPilotWatch,
  trendingWhiteSneakers,
  trendingHandbag,
  trendingWedges,
  trendingLipstick,
}

class HomeProductModel {
  const HomeProductModel({
    required this.id,
    required this.key,
    required this.imagePath,
    required this.cacheWidth,
    required this.cacheHeight,
    required this.currentPrice,
    required this.oldPrice,
    required this.discountPercent,
    required this.searchableTerms,
    this.rating,
    this.reviewCount,
  });

  final String id;
  final HomeProductKey key;
  final String imagePath;
  final int cacheWidth;
  final int cacheHeight;
  final int currentPrice;
  final int oldPrice;
  final int discountPercent;
  final List<String> searchableTerms;
  final double? rating;
  final int? reviewCount;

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
