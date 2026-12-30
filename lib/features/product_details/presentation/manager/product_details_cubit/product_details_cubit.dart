import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/utils/product_sort_filter.dart';
import '../../../data/models/similar_product_model.dart';
import '../../../data/repos/product_details_repo.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit(this._repo) : super(const ProductDetailsState());

  final ProductDetailsRepo _repo;

  Future<void> loadProduct({String? productId}) async {
    emit(state.copyWith(status: ProductDetailsStatus.loading));
    try {
      final product = await _repo.fetchProductDetails(productId: productId);
      if (isClosed) return;
      if (product == null) {
        emit(
          state.copyWith(
            status: ProductDetailsStatus.empty,
            visibleSimilarProducts: const [],
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: ProductDetailsStatus.loaded,
          product: product,
          currentImageIndex: 0,
          selectedSize: product.defaultSize,
          isDescriptionExpanded: false,
          visibleSimilarProducts: _computeVisibleSimilarProducts(
            products: product.similarProducts,
            sortOption: state.sortOption,
            minRating: state.minRating,
            priceRange: state.priceRange,
          ),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(status: ProductDetailsStatus.error));
    }
  }

  void setImageIndex(int index) {
    final total = state.product?.images.length ?? 0;
    if (total == 0) return;
    final clamped = index.clamp(0, total - 1);
    if (clamped == state.currentImageIndex) return;
    emit(state.copyWith(currentImageIndex: clamped));
  }

  void nextImage() => setImageIndex(state.currentImageIndex + 1);

  void previousImage() => setImageIndex(state.currentImageIndex - 1);

  void selectSize(String size) {
    if (size == state.selectedSize) return;
    emit(state.copyWith(selectedSize: size));
  }

  void toggleDescriptionExpanded() {
    emit(state.copyWith(isDescriptionExpanded: !state.isDescriptionExpanded));
  }

  void setSortOption(ProductSortOption option) {
    if (option == state.sortOption) return;
    final product = state.product;
    if (product == null) {
      emit(state.copyWith(sortOption: option));
      return;
    }
    emit(
      state.copyWith(
        sortOption: option,
        visibleSimilarProducts: _computeVisibleSimilarProducts(
          products: product.similarProducts,
          sortOption: option,
          minRating: state.minRating,
          priceRange: state.priceRange,
        ),
      ),
    );
  }

  void applyFilters({int? minRating, required ProductPriceRange priceRange}) {
    final product = state.product;
    if (product == null) {
      emit(
        state.copyWith(
          minRating: minRating,
          clearMinRating: minRating == null,
          priceRange: priceRange,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        minRating: minRating,
        clearMinRating: minRating == null,
        priceRange: priceRange,
        visibleSimilarProducts: _computeVisibleSimilarProducts(
          products: product.similarProducts,
          sortOption: state.sortOption,
          minRating: minRating,
          priceRange: priceRange,
        ),
      ),
    );
  }

  void resetFilters() {
    final product = state.product;
    if (product == null) {
      emit(
        state.copyWith(clearMinRating: true, priceRange: ProductPriceRange.all),
      );
      return;
    }
    emit(
      state.copyWith(
        clearMinRating: true,
        priceRange: ProductPriceRange.all,
        visibleSimilarProducts: _computeVisibleSimilarProducts(
          products: product.similarProducts,
          sortOption: state.sortOption,
          minRating: null,
          priceRange: ProductPriceRange.all,
        ),
      ),
    );
  }

  List<SimilarProductModel> _computeVisibleSimilarProducts({
    required List<SimilarProductModel> products,
    required ProductSortOption sortOption,
    required int? minRating,
    required ProductPriceRange priceRange,
  }) {
    final filtered = products.where((product) {
      if (minRating != null && product.rating < minRating) {
        return false;
      }
      return switch (priceRange) {
        ProductPriceRange.all => true,
        ProductPriceRange.under1000 => product.price < 1000,
        ProductPriceRange.from1000To3000 =>
          product.price >= 1000 && product.price <= 3000,
        ProductPriceRange.over3000 => product.price > 3000,
      };
    }).toList();

    switch (sortOption) {
      case ProductSortOption.featured:
        break;
      case ProductSortOption.priceLowToHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case ProductSortOption.priceHighToLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case ProductSortOption.highestRated:
        filtered.sort((a, b) {
          final ratingCmp = b.rating.compareTo(a.rating);
          return ratingCmp != 0
              ? ratingCmp
              : b.reviewCount.compareTo(a.reviewCount);
        });
      case ProductSortOption.mostReviewed:
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }

    return List.unmodifiable(filtered);
  }
}
