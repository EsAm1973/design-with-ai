import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class AppLoadingView extends StatelessWidget {
  const AppLoadingView({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.h,
          children: [
            CircularProgressIndicator(color: colorScheme.primary),
            Text(
              label,
              style: AppTextStyles.regular14.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppFeedbackView extends StatelessWidget {
  const AppFeedbackView({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.onActionPressed,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 24.w,
          vertical: 32.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12.h,
          children: [
            Icon(icon, size: 40.r, color: colorScheme.onSurfaceVariant),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.regular14.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            if (actionLabel != null && onActionPressed != null)
              OutlinedButton(
                onPressed: onActionPressed,
                child: Text(actionLabel!),
              ),
          ],
        ),
      ),
    );
  }
}
