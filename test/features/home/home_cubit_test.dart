import 'package:flutter_test/flutter_test.dart';

import 'package:design_with_ai/features/home/data/repos/home_repo_fake.dart';
import 'package:design_with_ai/features/home/presentation/manager/home_cubit/home_cubit.dart';
import 'package:design_with_ai/features/home/presentation/manager/home_cubit/home_state.dart';

void main() {
  group('HomeCubit', () {
    test('loadHome emits loading then loaded with fake data', () async {
      final cubit = HomeCubit(const HomeRepoFake());
      addTearDown(cubit.close);

      final emitted = <HomeState>[];
      final sub = cubit.stream.listen(emitted.add);
      addTearDown(sub.cancel);

      await cubit.loadHome();
      await Future<void>.delayed(Duration.zero);

      expect(emitted.length, 2);
      expect(emitted[0].status, HomeStatus.loading);
      expect(emitted[1].status, HomeStatus.loaded);
      expect(cubit.state.data, isNotNull);
      expect(cubit.state.data!.categories.length, 6);
      expect(cubit.state.data!.promoBanners.length, 3);
      expect(cubit.state.filteredDealProducts.length, 4);
      expect(cubit.state.filteredTrendingProducts.length, 5);
    });

    test('loadHome emits empty when repo returns empty data', () async {
      final cubit = HomeCubit(const HomeRepoFake(returnEmpty: true));
      addTearDown(cubit.close);

      await cubit.loadHome();

      expect(cubit.state.status, HomeStatus.empty);
      expect(cubit.state.filteredDealProducts, isEmpty);
      expect(cubit.state.filteredTrendingProducts, isEmpty);
    });

    test('loadHome emits error when repo throws', () async {
      final cubit = HomeCubit(const HomeRepoFake(simulateError: true));
      addTearDown(cubit.close);

      await cubit.loadHome();

      expect(cubit.state.status, HomeStatus.error);
    });

    test('updateSearchQuery filters English and Arabic products and clearSearch resets', () async {
      final cubit = HomeCubit(const HomeRepoFake());
      addTearDown(cubit.close);

      await cubit.loadHome();

      cubit.updateSearchQuery('  watch  ');
      expect(cubit.state.hasActiveSearch, isTrue);
      expect(cubit.state.hasSearchResults, isTrue);
      expect(cubit.state.filteredDealProducts.length, 1);
      expect(cubit.state.filteredTrendingProducts.length, 1);

      cubit.updateSearchQuery('كورتا');
      expect(cubit.state.filteredDealProducts.length, 1);
      expect(cubit.state.filteredTrendingProducts, isEmpty);

      cubit.updateSearchQuery('zzzzzz');
      expect(cubit.state.hasActiveSearch, isTrue);
      expect(cubit.state.hasSearchResults, isFalse);

      cubit.clearSearch();
      expect(cubit.state.hasActiveSearch, isFalse);
      expect(cubit.state.filteredDealProducts.length, 4);
      expect(cubit.state.filteredTrendingProducts.length, 5);
    });

    test('setBannerIndex updates and clamps within banner bounds', () async {
      final cubit = HomeCubit(const HomeRepoFake());
      addTearDown(cubit.close);

      await cubit.loadHome();

      cubit.setBannerIndex(2);
      expect(cubit.state.currentBannerIndex, 2);

      cubit.setBannerIndex(10);
      expect(cubit.state.currentBannerIndex, 2);

      cubit.setBannerIndex(-5);
      expect(cubit.state.currentBannerIndex, 0);
    });
  });
}
