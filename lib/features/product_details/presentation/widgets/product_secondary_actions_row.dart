import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductSecondaryActionsRow extends StatelessWidget {
  const ProductSecondaryActionsRow({
    super.key,
    required this.onViewSimilarPressed,
  });

  static const String viewSimilarIconAsset = 'assets/icons/ic_view_similar.svg';
  static const String compareIconAsset = 'assets/icons/ic_compare.svg';

  final VoidCallback onViewSimilarPressed;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Row(
      spacing: 4.w,
      children: [
        Expanded(
          child: _SecondaryActionTile(
            iconAsset: viewSimilarIconAsset,
            label: s.productViewSimilar,
            onTap: onViewSimilarPressed,
          ),
        ),
        Expanded(
          child: _SecondaryActionTile(
            iconAsset: compareIconAsset,
            label: s.productAddToCompare,
            onTap: null,
          ),
        ),
      ],
    );
  }
}

class _SecondaryActionTile extends StatelessWidget {
  const _SecondaryActionTile({
    required this.iconAsset,
    required this.label,
    required this.onTap,
  });

  final String iconAsset;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;

    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: 8.h,
        ),
        child: Row(
          spacing: 8.w,
          children: [
            SvgPicture.asset(
              iconAsset,
              width: 24.r,
              height: 24.r,
              colorFilter: ColorFilter.mode(
                ext.textPrimarySoft,
                BlendMode.srcIn,
              ),
              excludeFromSemantics: true,
            ),
            Expanded(
              child: Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.medium14.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ],
        ),
      ),
    );

    return Semantics(
      button: onTap != null,
      label: label,
      child: Material(
        color: colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: BorderSide(color: ext.cardBorder, width: 0.5),
        ),
        clipBehavior: Clip.antiAlias,
        child: onTap != null ? InkWell(onTap: onTap, child: content) : content,
      ),
    );
  }
}
