import '../../../../generated/l10n.dart';
import '../../data/models/wishlist_product_model.dart';
import '../manager/wishlist_cubit/wishlist_state.dart';

extension WishlistProductLocalization on WishlistProductKey {
  String localizedTitle(S s) => switch (this) {
    WishlistProductKey.blackWinterHoodie => s.wishlistProduct1Title,
    WishlistProductKey.mensStarry => s.wishlistProduct2Title,
    WishlistProductKey.blackDress => s.wishlistProduct3Title,
    WishlistProductKey.pinkEmbroideredDress => s.wishlistProduct4Title,
    WishlistProductKey.flareDress => s.wishlistProduct5Title,
    WishlistProductKey.denimDress => s.wishlistProduct6Title,
    WishlistProductKey.jordanStay => s.wishlistProduct7Title,
    WishlistProductKey.realme7 => s.wishlistProduct8Title,
    WishlistProductKey.sonyPs4 => s.wishlistProduct9Title,
    WishlistProductKey.blackJacket12 => s.wishlistProduct10Title,
    WishlistProductKey.d7200Camera => s.wishlistProduct11Title,
    WishlistProductKey.mensBoysShoes => s.wishlistProduct12Title,
    WishlistProductKey.muscleBlaze => s.wishlistProduct13Title,
    WishlistProductKey.hotChocolate => s.wishlistProduct14Title,
  };

  String localizedDescription(S s) => switch (this) {
    WishlistProductKey.blackWinterHoodie => s.wishlistProduct1Desc,
    WishlistProductKey.mensStarry => s.wishlistProduct2Desc,
    WishlistProductKey.blackDress => s.wishlistProduct3Desc,
    WishlistProductKey.pinkEmbroideredDress => s.wishlistProduct4Desc,
    WishlistProductKey.flareDress => s.wishlistProduct5Desc,
    WishlistProductKey.denimDress => s.wishlistProduct6Desc,
    WishlistProductKey.jordanStay => s.wishlistProduct7Desc,
    WishlistProductKey.realme7 => s.wishlistProduct8Desc,
    WishlistProductKey.sonyPs4 => s.wishlistProduct9Desc,
    WishlistProductKey.blackJacket12 => s.wishlistProduct10Desc,
    WishlistProductKey.d7200Camera => s.wishlistProduct11Desc,
    WishlistProductKey.mensBoysShoes => s.wishlistProduct12Desc,
    WishlistProductKey.muscleBlaze => s.wishlistProduct13Desc,
    WishlistProductKey.hotChocolate => s.wishlistProduct14Desc,
  };
}

extension WishlistSortLocalization on WishlistSortOption {
  String localizedLabel(S s) => switch (this) {
    WishlistSortOption.featured => s.sortOptionFeatured,
    WishlistSortOption.priceLowToHigh => s.sortOptionPriceLowToHigh,
    WishlistSortOption.priceHighToLow => s.sortOptionPriceHighToLow,
    WishlistSortOption.highestRated => s.sortOptionHighestRated,
    WishlistSortOption.mostReviewed => s.sortOptionMostReviewed,
  };
}

extension WishlistPriceRangeLocalization on WishlistPriceRange {
  String localizedLabel(S s) => switch (this) {
    WishlistPriceRange.all => s.filterAllOption,
    WishlistPriceRange.under1000 => s.filterPriceUnder1000,
    WishlistPriceRange.from1000To3000 => s.filterPrice1000To3000,
    WishlistPriceRange.over3000 => s.filterPriceOver3000,
  };
}
