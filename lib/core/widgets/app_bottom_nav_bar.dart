import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.homeLabel,
    required this.wishlistLabel,
    required this.cartLabel,
    required this.searchLabel,
    required this.settingLabel,
  });

  static const String homeIconAsset = 'assets/icons/ic_nav_home.svg';
  static const String wishlistIconAsset = 'assets/icons/ic_nav_wishlist.svg';
  static const String cartIconAsset = 'assets/icons/ic_nav_cart.svg';
  static const String searchIconAsset = 'assets/icons/ic_nav_search.svg';
  static const String settingsIconAsset = 'assets/icons/ic_nav_settings.svg';

  final int currentIndex;
  final ValueChanged<int> onTap;
  final String homeLabel;
  final String wishlistLabel;
  final String cartLabel;
  final String searchLabel;
  final String settingLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final barHeight = 68.h;
    final isCartSelected = currentIndex == 2;

    return SizedBox(
      height: barHeight + 10.h + bottomInset,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.bottomCenter,
        children: [
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: colorScheme.surface,
                border: isDark
                    ? Border(top: BorderSide(color: ext.divider, width: 1))
                    : null,
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: colorScheme.shadow.withValues(alpha: 0.1),
                          offset: const Offset(0, -1),
                          blurRadius: 1,
                        ),
                      ],
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.only(
                  bottom: bottomInset,
                  start: 8.w,
                  end: 8.w,
                ),
                child: SizedBox(
                  height: barHeight,
                  child: Row(
                    children: [
                      Expanded(
                        child: _NavTabButton(
                          label: homeLabel,
                          iconAsset: homeIconAsset,
                          isSelected: currentIndex == 0,
                          onTap: () => onTap(0),
                        ),
                      ),
                      Expanded(
                        child: _NavTabButton(
                          label: wishlistLabel,
                          iconAsset: wishlistIconAsset,
                          isSelected: currentIndex == 1,
                          onTap: () => onTap(1),
                        ),
                      ),
                      SizedBox(width: 64.w),
                      Expanded(
                        child: _NavTabButton(
                          label: searchLabel,
                          iconAsset: searchIconAsset,
                          isSelected: currentIndex == 3,
                          onTap: () => onTap(3),
                        ),
                      ),
                      Expanded(
                        child: _NavTabButton(
                          label: settingLabel,
                          iconAsset: settingsIconAsset,
                          isSelected: currentIndex == 4,
                          onTap: () => onTap(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          PositionedDirectional(
            top: 0,
            child: Semantics(
              button: true,
              selected: isCartSelected,
              label: cartLabel,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: isCartSelected ? ext.navActive : colorScheme.surface,
                  shape: BoxShape.circle,
                  border: isDark && !isCartSelected
                      ? Border.all(color: ext.cardBorder, width: 1)
                      : null,
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: colorScheme.shadow.withValues(alpha: 0.09),
                            offset: const Offset(0, 2),
                            blurRadius: 14,
                          ),
                        ],
                ),
                child: Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    onTap: () => onTap(2),
                    customBorder: const CircleBorder(),
                    child: SizedBox(
                      width: 56.r,
                      height: 56.r,
                      child: Center(
                        child: SvgPicture.asset(
                          cartIconAsset,
                          width: 24.r,
                          height: 24.r,
                          colorFilter: ColorFilter.mode(
                            isCartSelected
                                ? colorScheme.onPrimary
                                : colorScheme.onSurface,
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
    );
  }
}

class _NavTabButton extends StatelessWidget {
  const _NavTabButton({
    required this.label,
    required this.iconAsset,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final String iconAsset;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final color = isSelected ? ext.navActive : colorScheme.onSurface;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: Padding(
          padding: EdgeInsetsDirectional.symmetric(vertical: 8.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            spacing: 4.h,
            children: [
              SvgPicture.asset(
                iconAsset,
                width: 24.r,
                height: 24.r,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    (isSelected
                            ? AppTextStyles.medium12
                            : AppTextStyles.regular12)
                        .copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
