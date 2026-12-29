import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class HomeCarouselNextButton extends StatelessWidget {
  const HomeCarouselNextButton({super.key, required this.onPressed});

  static const String chevronRightAsset = 'assets/icons/ic_chevron_right.svg';

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;
    final s = S.of(context);

    return Semantics(
      button: true,
      label: s.scrollNextTooltip,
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
                    child: SvgPicture.asset(
                      chevronRightAsset,
                      width: 24.r,
                      height: 24.r,
                      matchTextDirection: true,
                      colorFilter: ColorFilter.mode(
                        ext.textPrimarySoft,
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
    );
  }
}
