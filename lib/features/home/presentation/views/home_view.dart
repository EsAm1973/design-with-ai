import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/app_routes.dart';
import '../../data/models/home_category_model.dart';
import '../../data/repos/home_repo.dart';
import '../../data/repos/home_repo_fake.dart';
import '../manager/home_cubit/home_cubit.dart';
import '../widgets/home_view_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({
    super.key,
    this.homeRepo = const HomeRepoFake(),
    this.onSortPressed,
    this.onFilterPressed,
    this.onCategoryPressed,
    this.onVoiceSearchPressed,
  });

  final HomeRepo homeRepo;
  final VoidCallback? onSortPressed;
  final VoidCallback? onFilterPressed;
  final ValueChanged<HomeCategoryModel>? onCategoryPressed;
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

    return BlocProvider<HomeCubit>(
      create: (_) => HomeCubit(homeRepo)..loadHome(),
      child: Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: SafeArea(
          bottom: false,
          child: HomeViewBody(
            onOpenDetails: (title, {entityId}) =>
                _openPlaceholderDetails(context, title, entityId: entityId),
            onOpenProductDetails: (productId) =>
                _openProductDetails(context, productId),
            onOpenProfile: () => context.push(AppRoutes.profile),
            onOpenTrendingProducts: () => context.go(AppRoutes.wishlist),
            onSortPressed: onSortPressed,
            onFilterPressed: onFilterPressed,
            onCategoryPressed: onCategoryPressed,
            onVoiceSearchPressed: onVoiceSearchPressed,
          ),
        ),
      ),
    );
  }
}
