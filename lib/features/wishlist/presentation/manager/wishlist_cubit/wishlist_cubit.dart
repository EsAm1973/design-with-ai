import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/wishlist_product_model.dart';
import '../../../data/repos/wishlist_repo.dart';
import 'wishlist_state.dart';

class WishlistCubit extends Cubit<WishlistState> {
  WishlistCubit(this._wishlistRepo) : super(const WishlistState());

  final WishlistRepo _wishlistRepo;

  Future<void> loadWishlist() async {
    emit(state.copyWith(status: WishlistStatus.loading));
    try {
      final data = await _wishlistRepo.fetchWishlistData();
      if (isClosed) return;
      if (data.isEmpty) {
        emit(
          state.copyWith(
            status: WishlistStatus.empty,
            data: data,
            visibleProducts: const [],
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          status: WishlistStatus.loaded,
          data: data,
          visibleProducts: _computeVisibleProducts(
            products: data.products,
            searchQuery: state.searchQuery,
            sortOption: state.sortOption,
            minRating: state.minRating,
            priceRange: state.priceRange,
          ),
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(status: WishlistStatus.error));
    }
  }

  void updateSearchQuery(String query) {
    final data = state.data;
    if (data == null) {
      emit(state.copyWith(searchQuery: query));
      return;
    }
    emit(
      state.copyWith(
        searchQuery: query,
        visibleProducts: _computeVisibleProducts(
          products: data.products,
          searchQuery: query,
          sortOption: state.sortOption,
          minRating: state.minRating,
          priceRange: state.priceRange,
        ),
      ),
    );
  }

  void clearSearch() {
    if (state.searchQuery.isEmpty) return;
    updateSearchQuery('');
  }

  void setSortOption(WishlistSortOption option) {
    if (option == state.sortOption) return;
    final data = state.data;
    if (data == null) {
      emit(state.copyWith(sortOption: option));
      return;
    }
    emit(
      state.copyWith(
        sortOption: option,
        visibleProducts: _computeVisibleProducts(
          products: data.products,
          searchQuery: state.searchQuery,
          sortOption: option,
          minRating: state.minRating,
          priceRange: state.priceRange,
        ),
      ),
    );
  }

  void applyFilters({int? minRating, required WishlistPriceRange priceRange}) {
    final data = state.data;
    if (data == null) {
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
        visibleProducts: _computeVisibleProducts(
          products: data.products,
          searchQuery: state.searchQuery,
          sortOption: state.sortOption,
          minRating: minRating,
          priceRange: priceRange,
        ),
      ),
    );
  }

  void resetAllFilters() {
    final data = state.data;
    if (data == null) {
      emit(
        state.copyWith(
          searchQuery: '',
          clearMinRating: true,
          priceRange: WishlistPriceRange.all,
        ),
      );
      return;
    }
    emit(
      state.copyWith(
        searchQuery: '',
        clearMinRating: true,
        priceRange: WishlistPriceRange.all,
        visibleProducts: _computeVisibleProducts(
          products: data.products,
          searchQuery: '',
          sortOption: state.sortOption,
          minRating: null,
          priceRange: WishlistPriceRange.all,
        ),
      ),
    );
  }

  List<WishlistProductModel> _computeVisibleProducts({
    required List<WishlistProductModel> products,
    required String searchQuery,
    required WishlistSortOption sortOption,
    required int? minRating,
    required WishlistPriceRange priceRange,
  }) {
    final normalized = searchQuery.trim().toLowerCase();
    final filtered = products.where((product) {
      if (normalized.isNotEmpty && !product.matchesQuery(normalized)) {
        return false;
      }
      if (minRating != null && product.rating < minRating) {
        return false;
      }
      return switch (priceRange) {
        WishlistPriceRange.all => true,
        WishlistPriceRange.under1000 => product.price < 1000,
        WishlistPriceRange.from1000To3000 =>
          product.price >= 1000 && product.price <= 3000,
        WishlistPriceRange.over3000 => product.price > 3000,
      };
    }).toList();

    switch (sortOption) {
      case WishlistSortOption.featured:
        break;
      case WishlistSortOption.priceLowToHigh:
        filtered.sort((a, b) => a.price.compareTo(b.price));
      case WishlistSortOption.priceHighToLow:
        filtered.sort((a, b) => b.price.compareTo(a.price));
      case WishlistSortOption.highestRated:
        filtered.sort((a, b) {
          final ratingCmp = b.rating.compareTo(a.rating);
          return ratingCmp != 0
              ? ratingCmp
              : b.reviewCount.compareTo(a.reviewCount);
        });
      case WishlistSortOption.mostReviewed:
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }

    return List.unmodifiable(filtered);
  }
}
