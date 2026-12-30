import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../data/repos/wishlist_repo.dart';
import '../../data/repos/wishlist_repo_fake.dart';
import '../manager/wishlist_cubit/wishlist_cubit.dart';
import '../widgets/wishlist_view_body.dart';

class WishlistView extends StatelessWidget {
  const WishlistView({
    super.key,
    this.wishlistRepo = const WishlistRepoFake(),
    this.onVoiceSearchPressed,
  });

  final WishlistRepo wishlistRepo;
  final VoidCallback? onVoiceSearchPressed;

  void _openPlaceholderDetails(
    BuildContext context,
    String title, {
    String? entityId,
  }) {
    final uri = Uri(
      path: AppRoutes.details,
      queryParameters: {
        'title': title,
        if (entityId != null && entityId.isNotEmpty) 'id': entityId,
      },
    );
    context.push(uri.toString());
  }

  void _openProductDetails(BuildContext context, String productId) {
    final uri = Uri(
      path: AppRoutes.productDetails,
      queryParameters: {'id': productId},
    );
    context.push(uri.toString());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocProvider<WishlistCubit>(
      create: (_) => WishlistCubit(wishlistRepo)..loadWishlist(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          bottom: false,
          child: WishlistViewBody(
            onOpenDetails: (title, {entityId}) =>
                _openPlaceholderDetails(context, title, entityId: entityId),
            onOpenProductDetails: (productId) =>
                _openProductDetails(context, productId),
            onOpenProfile: () => context.push(AppRoutes.profile),
            onVoiceSearchPressed: onVoiceSearchPressed,
          ),
        ),
      ),
    );
  }
}
