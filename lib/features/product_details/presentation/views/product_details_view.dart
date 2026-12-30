import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../data/models/similar_product_model.dart';
import '../../data/repos/product_details_repo.dart';
import '../../data/repos/product_details_repo_fake.dart';
import '../manager/product_details_cubit/product_details_cubit.dart';
import '../widgets/product_details_view_body.dart';

class ProductDetailsView extends StatelessWidget {
  const ProductDetailsView({
    super.key,
    this.productId,
    this.productDetailsRepo = const ProductDetailsRepoFake(),
  });

  final String? productId;
  final ProductDetailsRepo productDetailsRepo;

  void _handleBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.main);
    }
  }

  void _openCart(BuildContext context) {
    context.go(AppRoutes.cart);
  }

  void _openSimilarProduct(BuildContext context, SimilarProductModel product) {
    final uri = Uri(
      path: AppRoutes.productDetails,
      queryParameters: {'id': product.id},
    );
    context.push(uri.toString());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider<ProductDetailsCubit>(
      create: (_) =>
          ProductDetailsCubit(productDetailsRepo)
            ..loadProduct(productId: productId),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          bottom: false,
          child: ProductDetailsViewBody(
            productId: productId,
            onBackPressed: () => _handleBack(context),
            onOpenCart: () => _openCart(context),
            onOpenProduct: (product) => _openSimilarProduct(context, product),
          ),
        ),
      ),
    );
  }
}
