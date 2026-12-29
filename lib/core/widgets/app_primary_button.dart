import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.height,
    this.borderRadius,
    this.textStyle,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isEnabled;
  final double? height;
  final double? borderRadius;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedHeight = height ?? 55.h;
    final resolvedRadius = borderRadius ?? 4.r;
    final canPress = isEnabled && !isLoading && onPressed != null;

    return Semantics(
      button: true,
      enabled: canPress,
      label: label,
      child: SizedBox(
        width: double.infinity,
        height: resolvedHeight,
        child: ElevatedButton(
          onPressed: canPress ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            disabledBackgroundColor: isLoading
                ? colorScheme.primary
                : colorScheme.primary.withValues(alpha: 0.45),
            disabledForegroundColor: colorScheme.onPrimary,
            textStyle: textStyle ?? AppTextStyles.semiBold20,
            minimumSize: Size(double.infinity, resolvedHeight),
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(resolvedRadius),
            ),
            elevation: 0,
          ),
          child: isLoading
              ? SizedBox(
                  width: 22.r,
                  height: 22.r,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: colorScheme.onPrimary,
                  ),
                )
              : Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
        ),
      ),
    );
  }
}
