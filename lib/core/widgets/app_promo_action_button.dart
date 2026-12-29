import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

enum AppPromoActionVariant { outlined, filled }

class AppPromoActionButton extends StatelessWidget {
  const AppPromoActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppPromoActionVariant.outlined,
    this.borderRadius,
    this.padding,
    this.textStyle,
  });

  static const String arrowForwardAsset = 'assets/icons/ic_arrow_forward.svg';

  final String label;
  final VoidCallback? onPressed;
  final AppPromoActionVariant variant;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final radius = borderRadius ?? 4.r;
    final resolvedPadding =
        padding ??
        EdgeInsetsDirectional.symmetric(horizontal: 10.w, vertical: 6.h);
    final isFilled = variant == AppPromoActionVariant.filled;
    final foreground = colorScheme.onPrimary;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: isFilled ? colorScheme.primary : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: isFilled
              ? BorderSide.none
              : BorderSide(color: foreground, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: resolvedPadding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4.w,
              children: [
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: (textStyle ?? AppTextStyles.semiBold12).copyWith(
                      color: foreground,
                    ),
                  ),
                ),
                SvgPicture.asset(
                  arrowForwardAsset,
                  width: 16.r,
                  height: 16.r,
                  matchTextDirection: true,
                  colorFilter: ColorFilter.mode(foreground, BlendMode.srcIn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
