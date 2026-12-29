import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';

class AppActionChipButton extends StatelessWidget {
  const AppActionChipButton({
    super.key,
    required this.label,
    required this.iconAsset,
    required this.onPressed,
    this.isActive = false,
  });

  final String label;
  final String iconAsset;
  final VoidCallback? onPressed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;

    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(6.r),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Center(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(6.r),
                  border: isActive
                      ? Border.all(color: colorScheme.primary, width: 1)
                      : (isDark
                            ? Border.all(color: ext.cardBorder, width: 1)
                            : null),
                  boxShadow: isDark
                      ? null
                      : [
                          BoxShadow(
                            color: colorScheme.shadow.withValues(alpha: 0.08),
                            offset: const Offset(1, 1),
                            blurRadius: 16,
                          ),
                        ],
                ),
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4.w,
                    children: [
                      Text(
                        label,
                        style: AppTextStyles.regular12.copyWith(
                          color: isActive
                              ? colorScheme.primary
                              : colorScheme.onSurface,
                        ),
                      ),
                      SvgPicture.asset(
                        iconAsset,
                        width: 16.r,
                        height: 16.r,
                        colorFilter: ColorFilter.mode(
                          isActive ? colorScheme.primary : ext.textPrimarySoft,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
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
