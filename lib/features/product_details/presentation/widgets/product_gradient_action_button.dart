import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductActionButtonsRow extends StatelessWidget {
  const ProductActionButtonsRow({
    super.key,
    required this.onGoToCartPressed,
    required this.onBuyNowPressed,
  });

  static const String cartIconAsset = 'assets/icons/ic_cta_cart.svg';
  static const String buyNowIconAsset = 'assets/icons/ic_buy_now.svg';

  final VoidCallback onGoToCartPressed;
  final VoidCallback onBuyNowPressed;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final s = S.of(context);

    return Wrap(
      spacing: 12.w,
      runSpacing: 8.h,
      children: [
        ProductGradientActionButton(
          label: s.productGoToCart,
          iconAsset: cartIconAsset,
          gradientStart: ext.cartGradientStart,
          gradientEnd: ext.cartGradientEnd,
          onPressed: onGoToCartPressed,
        ),
        ProductGradientActionButton(
          label: s.productBuyNow,
          iconAsset: buyNowIconAsset,
          gradientStart: ext.buyGradientStart,
          gradientEnd: ext.buyGradientEnd,
          onPressed: onBuyNowPressed,
        ),
      ],
    );
  }
}

class ProductGradientActionButton extends StatelessWidget {
  const ProductGradientActionButton({
    super.key,
    required this.label,
    required this.iconAsset,
    required this.gradientStart,
    required this.gradientEnd,
    required this.onPressed,
  });

  final String label;
  final String iconAsset;
  final Color gradientStart;
  final Color gradientEnd;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final circleSize = 40.r;
    final pillHeight = 36.r;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadiusDirectional.horizontal(
            start: Radius.circular(20.r),
            end: Radius.circular(4.r),
          ).resolve(Directionality.of(context)),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: 48, minWidth: 136.w),
            child: Center(
              widthFactor: 1,
              child: Stack(
                alignment: AlignmentDirectional.centerStart,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: pillHeight,
                      minWidth: 136.w,
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [gradientStart, gradientEnd],
                        ),
                        borderRadius: BorderRadiusDirectional.horizontal(
                          start: Radius.circular(20.r),
                          end: Radius.circular(4.r),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.only(
                          start: circleSize + 8.w,
                          end: 12.w,
                          top: 6.r,
                          bottom: 6.r,
                        ),
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.medium16.copyWith(
                            color: colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [gradientStart, gradientEnd],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: colorScheme.shadow.withValues(alpha: 0.18),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: SizedBox(
                      width: circleSize,
                      height: circleSize,
                      child: Center(
                        child: SvgPicture.asset(
                          iconAsset,
                          width: 24.r,
                          height: 24.r,
                          colorFilter: ColorFilter.mode(
                            colorScheme.onPrimary,
                            BlendMode.srcIn,
                          ),
                          excludeFromSemantics: true,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
