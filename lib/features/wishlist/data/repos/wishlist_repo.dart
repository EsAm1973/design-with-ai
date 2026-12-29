import '../models/wishlist_data_model.dart';

abstract interface class WishlistRepo {
  Future<WishlistDataModel> fetchWishlistData();
}
