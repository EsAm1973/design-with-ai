import '../../generated/l10n.dart';

enum ProductSortOption {
  featured,
  priceLowToHigh,
  priceHighToLow,
  highestRated,
  mostReviewed,
}

enum ProductPriceRange { all, under1000, from1000To3000, over3000 }

extension ProductSortOptionLocalization on ProductSortOption {
  String localizedLabel(S s) => switch (this) {
    ProductSortOption.featured => s.sortOptionFeatured,
    ProductSortOption.priceLowToHigh => s.sortOptionPriceLowToHigh,
    ProductSortOption.priceHighToLow => s.sortOptionPriceHighToLow,
    ProductSortOption.highestRated => s.sortOptionHighestRated,
    ProductSortOption.mostReviewed => s.sortOptionMostReviewed,
  };
}

extension ProductPriceRangeLocalization on ProductPriceRange {
  String localizedLabel(S s) => switch (this) {
    ProductPriceRange.all => s.filterAllOption,
    ProductPriceRange.under1000 => s.filterPriceUnder1000,
    ProductPriceRange.from1000To3000 => s.filterPrice1000To3000,
    ProductPriceRange.over3000 => s.filterPriceOver3000,
  };
}
