import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.avatarAssetPath,
    required this.brandName,
    required this.menuSemanticLabel,
    required this.profileSemanticLabel,
    required this.onMenuPressed,
    required this.onAvatarPressed,
  });

  static const String menuIconAsset = 'assets/icons/ic_menu.svg';
  static const String logoMarkAsset = 'assets/images/logo_mark.png';

  final String avatarAssetPath;
  final String brandName;
  final String menuSemanticLabel;
  final String profileSemanticLabel;
  final VoidCallback onMenuPressed;
  final VoidCallback onAvatarPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;

    return SizedBox(
      height: 56.h,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Semantics(
              button: true,
              label: menuSemanticLabel,
              child: InkWell(
                onTap: onMenuPressed,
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
                            menuIconAsset,
                            width: 24.r,
                            height: 24.r,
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
            Directionality(
              textDirection: TextDirection.ltr,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 9.w,
                children: [
                  Image.asset(
                    logoMarkAsset,
                    width: 38.8.w,
                    height: 31.h,
                    fit: BoxFit.contain,
                    cacheWidth: 117,
                    cacheHeight: 93,
                  ),
                  Text(
                    brandName,
                    style: AppTextStyles.brandLogo18.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                ],
              ),
            ),
            Semantics(
              button: true,
              label: profileSemanticLabel,
              child: InkWell(
                onTap: onAvatarPressed,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: ClipOval(
                      child: Image.asset(
                        avatarAssetPath,
                        width: 40.r,
                        height: 40.r,
                        fit: BoxFit.cover,
                        cacheWidth: 80,
                        cacheHeight: 80,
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
