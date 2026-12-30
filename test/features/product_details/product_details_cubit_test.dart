import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/core/utils/product_sort_filter.dart';
import 'package:design_with_ai/features/product_details/data/repos/product_details_repo_fake.dart';
import 'package:design_with_ai/features/product_details/presentation/manager/product_details_cubit/product_details_cubit.dart';
import 'package:design_with_ai/features/product_details/presentation/manager/product_details_cubit/product_details_state.dart';

void main() {
  group('ProductDetailsCubit', () {
    test(
      'loads product details successfully with default size and similar items',
      () async {
        final cubit = ProductDetailsCubit(const ProductDetailsRepoFake());
        addTearDown(cubit.close);

        await cubit.loadProduct(productId: 'nike-sneakers-1');

        expect(cubit.state.status, ProductDetailsStatus.loaded);
        expect(cubit.state.product, isNotNull);
        expect(cubit.state.product!.id, 'nike-sneakers-1');
        expect(cubit.state.selectedSize, '7 UK');
        expect(cubit.state.currentImageIndex, 0);
        expect(cubit.state.isDescriptionExpanded, isFalse);
        expect(cubit.state.visibleSimilarProducts.length, 4);
      },
    );

    test('emits error state when repository throws', () async {
      final cubit = ProductDetailsCubit(
        const ProductDetailsRepoFake(simulateError: true),
      );
      addTearDown(cubit.close);

      await cubit.loadProduct();

      expect(cubit.state.status, ProductDetailsStatus.error);
      expect(cubit.state.product, isNull);
    });

    test('emits empty state when repository returns null', () async {
      final cubit = ProductDetailsCubit(
        const ProductDetailsRepoFake(returnEmpty: true),
      );
      addTearDown(cubit.close);

      await cubit.loadProduct();

      expect(cubit.state.status, ProductDetailsStatus.empty);
      expect(cubit.state.visibleSimilarProducts, isEmpty);
    });

    test(
      'updates image index with clamping via nextImage and previousImage',
      () async {
        final cubit = ProductDetailsCubit(const ProductDetailsRepoFake());
        addTearDown(cubit.close);
        await cubit.loadProduct();

        cubit.previousImage();
        expect(cubit.state.currentImageIndex, 0);

        cubit.nextImage();
        expect(cubit.state.currentImageIndex, 1);

        cubit.setImageIndex(99);
        expect(cubit.state.currentImageIndex, 4);

        cubit.previousImage();
        expect(cubit.state.currentImageIndex, 3);
      },
    );

    test('selects size and toggles description expanded state', () async {
      final cubit = ProductDetailsCubit(const ProductDetailsRepoFake());
      addTearDown(cubit.close);
      await cubit.loadProduct();

      cubit.selectSize('9 UK');
      expect(cubit.state.selectedSize, '9 UK');

      cubit.toggleDescriptionExpanded();
      expect(cubit.state.isDescriptionExpanded, isTrue);

      cubit.toggleDescriptionExpanded();
      expect(cubit.state.isDescriptionExpanded, isFalse);
    });

    test(
      'sorts and filters similar products cleanly and resets filters',
      () async {
        final cubit = ProductDetailsCubit(const ProductDetailsRepoFake());
        addTearDown(cubit.close);
        await cubit.loadProduct();

        cubit.setSortOption(ProductSortOption.priceLowToHigh);
        expect(cubit.state.hasActiveSort, isTrue);
        expect(cubit.state.visibleSimilarProducts.first.price, 1500);

        cubit.setSortOption(ProductSortOption.mostReviewed);
        expect(cubit.state.visibleSimilarProducts.first.reviewCount, 256890);

        cubit.applyFilters(minRating: 5, priceRange: ProductPriceRange.all);
        expect(cubit.state.hasActiveFilter, isTrue);
        expect(cubit.state.visibleSimilarProducts, isEmpty);

        cubit.resetFilters();
        expect(cubit.state.hasActiveFilter, isFalse);
        expect(cubit.state.visibleSimilarProducts.length, 4);
      },
    );
  });
}
