import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/models/home_product_model.dart';
import '../../../data/repos/home_repo.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._homeRepo) : super(const HomeState());

  final HomeRepo _homeRepo;

  Future<void> loadHome() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final data = await _homeRepo.fetchHomeData();
      if (isClosed) return;
      if (data.isEmpty) {
        emit(
          state.copyWith(
            status: HomeStatus.empty,
            data: data,
            filteredDealProducts: const [],
            filteredTrendingProducts: const [],
          ),
        );
        return;
      }

      final normalized = state.searchQuery.trim().toLowerCase();
      emit(
        state.copyWith(
          status: HomeStatus.loaded,
          data: data,
          filteredDealProducts: _filterProducts(data.dealProducts, normalized),
          filteredTrendingProducts: _filterProducts(
            data.trendingProducts,
            normalized,
          ),
          currentBannerIndex: 0,
        ),
      );
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(status: HomeStatus.error));
    }
  }

  void updateSearchQuery(String query) {
    final data = state.data;
    if (data == null) {
      emit(state.copyWith(searchQuery: query));
      return;
    }
    final normalized = query.trim().toLowerCase();
    emit(
      state.copyWith(
        searchQuery: query,
        filteredDealProducts: _filterProducts(data.dealProducts, normalized),
        filteredTrendingProducts: _filterProducts(
          data.trendingProducts,
          normalized,
        ),
      ),
    );
  }

  void clearSearch() {
    if (state.searchQuery.isEmpty) return;
    updateSearchQuery('');
  }

  void setBannerIndex(int index) {
    final bannerCount = state.data?.promoBanners.length ?? 0;
    if (bannerCount == 0) return;
    final clamped = index.clamp(0, bannerCount - 1);
    if (clamped == state.currentBannerIndex) return;
    emit(state.copyWith(currentBannerIndex: clamped));
  }

  List<HomeProductModel> _filterProducts(
    List<HomeProductModel> products,
    String normalizedQuery,
  ) {
    if (normalizedQuery.isEmpty) return products;
    return products
        .where((product) => product.matchesQuery(normalizedQuery))
        .toList(growable: false);
  }
}
