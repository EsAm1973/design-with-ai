import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductDetailsAppBar extends StatelessWidget {
  const ProductDetailsAppBar({
    super.key,
    required this.onBackPressed,
    required this.onCartPressed,
  });

  static const String backIconAsset = 'assets/icons/ic_back.svg';
  static const String cartIconAsset = 'assets/icons/ic_cta_cart.svg';

  final VoidCallback onBackPressed;
  final VoidCallback onCartPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return SizedBox(
      height: 56.h,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Semantics(
              button: true,
              label: s.backTooltip,
              child: InkWell(
                onTap: onBackPressed,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: SvgPicture.asset(
                      backIconAsset,
                      width: 11.w,
                      height: 20.h,
                      matchTextDirection: true,
                      colorFilter: ColorFilter.mode(
                        colorScheme.onSurface,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Semantics(
              button: true,
              label: s.productDetailsCartTooltip,
              child: InkWell(
                onTap: onCartPressed,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHigh,
                        shape: BoxShape.circle,
                      ),
                      child: SizedBox(
                        width: 32.r,
                        height: 32.r,
                        child: Center(
                          child: SvgPicture.asset(
                            cartIconAsset,
                            width: 18.r,
                            height: 18.r,
                            colorFilter: ColorFilter.mode(
                              ext.iconCharcoal,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
