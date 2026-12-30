import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme_extension.dart';

class AppCarouselNavButton extends StatelessWidget {
  const AppCarouselNavButton({
    super.key,
    required this.onPressed,
    required this.semanticLabel,
    this.isPrevious = false,
  });

  static const String chevronRightAsset = 'assets/icons/ic_chevron_right.svg';

  final VoidCallback onPressed;
  final String semanticLabel;
  final bool isPrevious;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;

    final icon = SvgPicture.asset(
      chevronRightAsset,
      width: 24.r,
      height: 24.r,
      matchTextDirection: true,
      colorFilter: ColorFilter.mode(ext.textPrimarySoft, BlendMode.srcIn),
    );

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: 48,
            height: 48,
            child: Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ext.carouselNavSurface,
                  shape: BoxShape.circle,
                ),
                child: SizedBox(
                  width: 40.r,
                  height: 40.r,
                  child: Center(
                    child: isPrevious
                        ? Transform.flip(flipX: true, child: icon)
                        : icon,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
