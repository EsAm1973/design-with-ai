import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/features/wishlist/data/repos/wishlist_repo_fake.dart';
import 'package:design_with_ai/features/wishlist/presentation/manager/wishlist_cubit/wishlist_cubit.dart';
import 'package:design_with_ai/features/wishlist/presentation/manager/wishlist_cubit/wishlist_state.dart';

void main() {
  group('WishlistCubit', () {
    test('loadWishlist emits loading then loaded with 14 items', () async {
      final cubit = WishlistCubit(const WishlistRepoFake());
      addTearDown(cubit.close);

      final emitted = <WishlistState>[];
      final sub = cubit.stream.listen(emitted.add);
      addTearDown(sub.cancel);

      await cubit.loadWishlist();
      await Future<void>.delayed(Duration.zero);

      expect(emitted.length, 2);
      expect(emitted[0].status, WishlistStatus.loading);
      expect(emitted[1].status, WishlistStatus.loaded);
      expect(cubit.state.data, isNotNull);
      expect(cubit.state.data!.totalItemsLabel, '52,082');
      expect(cubit.state.visibleProducts.length, 14);
    });

    test('loadWishlist emits empty when repo returns empty data', () async {
      final cubit = WishlistCubit(const WishlistRepoFake(returnEmpty: true));
      addTearDown(cubit.close);

      await cubit.loadWishlist();

      expect(cubit.state.status, WishlistStatus.empty);
      expect(cubit.state.visibleProducts, isEmpty);
    });

    test('loadWishlist emits error when repo throws', () async {
      final cubit = WishlistCubit(const WishlistRepoFake(simulateError: true));
      addTearDown(cubit.close);

      await cubit.loadWishlist();

      expect(cubit.state.status, WishlistStatus.error);
    });

    test('updateSearchQuery filters English and Arabic products and clearSearch resets', () async {
      final cubit = WishlistCubit(const WishlistRepoFake());
      addTearDown(cubit.close);

      await cubit.loadWishlist();

      cubit.updateSearchQuery('  dress  ');
      expect(cubit.state.hasActiveSearch, isTrue);
      expect(cubit.state.hasActiveCriteria, isTrue);
      expect(cubit.state.visibleProducts.length, 4);

      cubit.updateSearchQuery('كاميرا');
      expect(cubit.state.visibleProducts.length, 1);
      expect(cubit.state.visibleProducts.first.id, 'wish-11');

      cubit.updateSearchQuery('no-such-item');
      expect(cubit.state.hasResults, isFalse);

      cubit.clearSearch();
      expect(cubit.state.hasActiveSearch, isFalse);
      expect(cubit.state.visibleProducts.length, 14);
    });

    test('setSortOption sorts products accurately', () async {
      final cubit = WishlistCubit(const WishlistRepoFake());
      addTearDown(cubit.close);

      await cubit.loadWishlist();

      cubit.setSortOption(WishlistSortOption.priceLowToHigh);
      expect(cubit.state.hasActiveSort, isTrue);
      expect(cubit.state.visibleProducts.first.price, 200);
      expect(cubit.state.visibleProducts.last.price, 26999);

      cubit.setSortOption(WishlistSortOption.priceHighToLow);
      expect(cubit.state.visibleProducts.first.price, 26999);
      expect(cubit.state.visibleProducts.last.price, 200);

      cubit.setSortOption(WishlistSortOption.highestRated);
      expect(cubit.state.visibleProducts.first.rating, 5.0);

      cubit.setSortOption(WishlistSortOption.mostReviewed);
      expect(cubit.state.visibleProducts.first.reviewCount, 1345678);

      cubit.setSortOption(WishlistSortOption.featured);
      expect(cubit.state.hasActiveSort, isFalse);
      expect(cubit.state.visibleProducts.first.id, 'wish-1');
    });

    test('applyFilters filters by rating and price range and resetAllFilters clears criteria', () async {
      final cubit = WishlistCubit(const WishlistRepoFake());
      addTearDown(cubit.close);

      await cubit.loadWishlist();

      cubit.applyFilters(
        minRating: 4,
        priceRange: WishlistPriceRange.under1000,
      );
      expect(cubit.state.hasActiveFilter, isTrue);
      expect(cubit.state.visibleProducts, isNotEmpty);
      for (final item in cubit.state.visibleProducts) {
        expect(item.rating, greaterThanOrEqualTo(4.0));
        expect(item.price, lessThan(1000));
      }

      cubit.applyFilters(minRating: 5, priceRange: WishlistPriceRange.over3000);
      expect(cubit.state.hasResults, isFalse);

      cubit.resetAllFilters();
      expect(cubit.state.hasActiveFilter, isFalse);
      expect(cubit.state.hasActiveSearch, isFalse);
      expect(cubit.state.visibleProducts.length, 14);
    });
  });
}
