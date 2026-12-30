import '../../../../../core/utils/product_sort_filter.dart';
import '../../../data/models/product_details_model.dart';
import '../../../data/models/similar_product_model.dart';

enum ProductDetailsStatus { initial, loading, loaded, empty, error }

class ProductDetailsState {
  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.product,
    this.currentImageIndex = 0,
    this.selectedSize = '',
    this.isDescriptionExpanded = false,
    this.visibleSimilarProducts = const [],
    this.sortOption = ProductSortOption.featured,
    this.minRating,
    this.priceRange = ProductPriceRange.all,
  });

  final ProductDetailsStatus status;
  final ProductDetailsModel? product;
  final int currentImageIndex;
  final String selectedSize;
  final bool isDescriptionExpanded;
  final List<SimilarProductModel> visibleSimilarProducts;
  final ProductSortOption sortOption;
  final int? minRating;
  final ProductPriceRange priceRange;

  bool get hasActiveSort => sortOption != ProductSortOption.featured;

  bool get hasActiveFilter =>
      minRating != null || priceRange != ProductPriceRange.all;

  bool get hasSimilarResults => visibleSimilarProducts.isNotEmpty;

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    ProductDetailsModel? product,
    int? currentImageIndex,
    String? selectedSize,
    bool? isDescriptionExpanded,
    List<SimilarProductModel>? visibleSimilarProducts,
    ProductSortOption? sortOption,
    int? minRating,
    bool clearMinRating = false,
    ProductPriceRange? priceRange,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      product: product ?? this.product,
      currentImageIndex: currentImageIndex ?? this.currentImageIndex,
      selectedSize: selectedSize ?? this.selectedSize,
      isDescriptionExpanded:
          isDescriptionExpanded ?? this.isDescriptionExpanded,
      visibleSimilarProducts:
          visibleSimilarProducts ?? this.visibleSimilarProducts,
      sortOption: sortOption ?? this.sortOption,
      minRating: clearMinRating ? null : (minRating ?? this.minRating),
      priceRange: priceRange ?? this.priceRange,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductDetailsState &&
        other.status == status &&
        other.product == product &&
        other.currentImageIndex == currentImageIndex &&
        other.selectedSize == selectedSize &&
        other.isDescriptionExpanded == isDescriptionExpanded &&
        _listEquals(other.visibleSimilarProducts, visibleSimilarProducts) &&
        other.sortOption == sortOption &&
        other.minRating == minRating &&
        other.priceRange == priceRange;
  }

  @override
  int get hashCode => Object.hash(
    status,
    product,
    currentImageIndex,
    selectedSize,
    isDescriptionExpanded,
    Object.hashAll(visibleSimilarProducts),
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
