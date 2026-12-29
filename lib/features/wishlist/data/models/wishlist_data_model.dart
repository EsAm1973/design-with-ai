import 'wishlist_product_model.dart';

class WishlistDataModel {
  const WishlistDataModel({
    required this.totalItemsLabel,
    required this.avatarAssetPath,
    required this.products,
  });

  final String totalItemsLabel;
  final String avatarAssetPath;
  final List<WishlistProductModel> products;

  bool get isEmpty => products.isEmpty;
}
