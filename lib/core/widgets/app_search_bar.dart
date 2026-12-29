import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import '../theme/app_theme_extension.dart';

class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.onVoicePressed,
    this.showClearButton = false,
    this.clearTooltip,
    this.voiceTooltip,
  });

  static const String searchIconAsset = 'assets/icons/ic_search.svg';
  static const String micIconAsset = 'assets/icons/ic_mic.svg';

  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final VoidCallback? onVoicePressed;
  final bool showClearButton;
  final String? clearTooltip;
  final String? voiceTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(6.r),
        border: isDark ? Border.all(color: ext.cardBorder, width: 1) : null,
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: colorScheme.shadow.withValues(alpha: 0.04),
                  offset: const Offset(0, 2),
                  blurRadius: 9,
                ),
              ],
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: 40.h),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: 16.w, end: 10.w),
              child: SvgPicture.asset(
                searchIconAsset,
                width: 20.r,
                height: 20.r,
                colorFilter: ColorFilter.mode(ext.textSubtle, BlendMode.srcIn),
              ),
            ),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
                textInputAction: TextInputAction.search,
                textAlign: TextAlign.start,
                style: AppTextStyles.regular14.copyWith(
                  color: colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  isDense: true,
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsetsDirectional.symmetric(
                    vertical: 10.h,
                  ),
                  hintText: hintText,
                  hintStyle: AppTextStyles.regular14.copyWith(
                    color: ext.textSubtle,
                  ),
                ),
              ),
            ),
            if (showClearButton && onClear != null)
              IconButton(
                onPressed: onClear,
                tooltip: clearTooltip,
                constraints: BoxConstraints(minWidth: 40.r, minHeight: 40.h),
                padding: EdgeInsetsDirectional.zero,
                icon: Icon(
                  Icons.close_rounded,
                  size: 18.r,
                  color: ext.textSubtle,
                ),
              ),
            IconButton(
              onPressed: onVoicePressed,
              tooltip: voiceTooltip,
              constraints: BoxConstraints(minWidth: 44.r, minHeight: 40.h),
              padding: EdgeInsetsDirectional.only(end: 8.w),
              icon: SvgPicture.asset(
                micIconAsset,
                width: 24.r,
                height: 24.r,
                colorFilter: ColorFilter.mode(ext.textSubtle, BlendMode.srcIn),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
