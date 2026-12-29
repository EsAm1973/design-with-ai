import '../../../data/models/home_data_model.dart';
import '../../../data/models/home_product_model.dart';

enum HomeStatus { initial, loading, loaded, empty, error }

class HomeState {
  const HomeState({
    this.status = HomeStatus.initial,
    this.data,
    this.filteredDealProducts = const [],
    this.filteredTrendingProducts = const [],
    this.searchQuery = '',
    this.currentBannerIndex = 0,
  });

  final HomeStatus status;
  final HomeDataModel? data;
  final List<HomeProductModel> filteredDealProducts;
  final List<HomeProductModel> filteredTrendingProducts;
  final String searchQuery;
  final int currentBannerIndex;

  bool get hasActiveSearch => searchQuery.trim().isNotEmpty;

  bool get hasSearchResults =>
      filteredDealProducts.isNotEmpty || filteredTrendingProducts.isNotEmpty;

  HomeState copyWith({
    HomeStatus? status,
    HomeDataModel? data,
    List<HomeProductModel>? filteredDealProducts,
    List<HomeProductModel>? filteredTrendingProducts,
    String? searchQuery,
    int? currentBannerIndex,
  }) {
    return HomeState(
      status: status ?? this.status,
      data: data ?? this.data,
      filteredDealProducts: filteredDealProducts ?? this.filteredDealProducts,
      filteredTrendingProducts:
          filteredTrendingProducts ?? this.filteredTrendingProducts,
      searchQuery: searchQuery ?? this.searchQuery,
      currentBannerIndex: currentBannerIndex ?? this.currentBannerIndex,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is HomeState &&
        other.status == status &&
        other.data == data &&
        _listEquals(other.filteredDealProducts, filteredDealProducts) &&
        _listEquals(other.filteredTrendingProducts, filteredTrendingProducts) &&
        other.searchQuery == searchQuery &&
        other.currentBannerIndex == currentBannerIndex;
  }

  @override
  int get hashCode => Object.hash(
    status,
    data,
    Object.hashAll(filteredDealProducts),
    Object.hashAll(filteredTrendingProducts),
    searchQuery,
    currentBannerIndex,
  );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
