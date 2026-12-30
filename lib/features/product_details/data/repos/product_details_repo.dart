import '../models/product_details_model.dart';

abstract interface class ProductDetailsRepo {
  Future<ProductDetailsModel?> fetchProductDetails({String? productId});
}
