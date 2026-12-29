import '../../../data/models/wishlist_data_model.dart';
import '../../../data/models/wishlist_product_model.dart';

enum WishlistStatus { initial, loading, loaded, empty, error }

enum WishlistSortOption {
  featured,
  priceLowToHigh,
  priceHighToLow,
  highestRated,
  mostReviewed,
}

enum WishlistPriceRange { all, under1000, from1000To3000, over3000 }

class WishlistState {
  const WishlistState({
    this.status = WishlistStatus.initial,
    this.data,
    this.visibleProducts = const [],
    this.searchQuery = '',
    this.sortOption = WishlistSortOption.featured,
    this.minRating,
    this.priceRange = WishlistPriceRange.all,
  });

  final WishlistStatus status;
  final WishlistDataModel? data;
  final List<WishlistProductModel> visibleProducts;
  final String searchQuery;
  final WishlistSortOption sortOption;
  final int? minRating;
  final WishlistPriceRange priceRange;

  bool get hasActiveSearch => searchQuery.trim().isNotEmpty;

  bool get hasActiveSort => sortOption != WishlistSortOption.featured;

  bool get hasActiveFilter =>
      minRating != null || priceRange != WishlistPriceRange.all;

  bool get hasActiveCriteria => hasActiveSearch || hasActiveFilter;

  bool get hasResults => visibleProducts.isNotEmpty;

  WishlistState copyWith({
    WishlistStatus? status,
    WishlistDataModel? data,
    List<WishlistProductModel>? visibleProducts,
    String? searchQuery,
    WishlistSortOption? sortOption,
    int? minRating,
    bool clearMinRating = false,
    WishlistPriceRange? priceRange,
  }) {
    return WishlistState(
      status: status ?? this.status,
      data: data ?? this.data,
      visibleProducts: visibleProducts ?? this.visibleProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      sortOption: sortOption ?? this.sortOption,
      minRating: clearMinRating ? null : (minRating ?? this.minRating),
      priceRange: priceRange ?? this.priceRange,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is WishlistState &&
        other.status == status &&
        other.data == data &&
        _listEquals(other.visibleProducts, visibleProducts) &&
        other.searchQuery == searchQuery &&
        other.sortOption == sortOption &&
        other.minRating == minRating &&
        other.priceRange == priceRange;
  }

  @override
  int get hashCode => Object.hash(
    status,
    data,
    Object.hashAll(visibleProducts),
    searchQuery,
    sortOption,
    minRating,
    priceRange,
  );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
