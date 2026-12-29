import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_page_indicator.dart';
import '../../../../generated/l10n.dart';

class OnboardingBottomBar extends StatelessWidget {
  const OnboardingBottomBar({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.onPrevious,
    required this.onNext,
    required this.onGetStarted,
  });

  final int currentIndex;
  final int totalCount;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onGetStarted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);
    final isFirstPage = currentIndex == 0;
    final isLastPage = currentIndex >= totalCount - 1;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(17.w, 0, 17.w, 12.h),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: isFirstPage
                  ? const SizedBox.shrink()
                  : _OnboardingNavActionButton(
                      label: s.onboardingPrev,
                      color: ext.onboardingPrev,
                      alignment: AlignmentDirectional.centerStart,
                      padding: EdgeInsetsDirectional.only(end: 12.w),
                      onPressed: onPrevious,
                    ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
            child: AppPageIndicator(
              count: totalCount,
              currentIndex: currentIndex,
            ),
          ),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: _OnboardingNavActionButton(
                label: isLastPage ? s.onboardingGetStarted : s.onboardingNext,
                color: colorScheme.primary,
                alignment: AlignmentDirectional.centerEnd,
                padding: EdgeInsetsDirectional.only(start: 12.w),
                onPressed: isLastPage ? onGetStarted : onNext,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingNavActionButton extends StatelessWidget {
  const _OnboardingNavActionButton({
    required this.label,
    required this.color,
    required this.alignment,
    required this.padding,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final AlignmentGeometry alignment;
  final EdgeInsetsGeometry padding;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        textStyle: AppTextStyles.semiBold18,
        minimumSize: const Size(48, 48),
        padding: padding,
        alignment: alignment,
        tapTargetSize: MaterialTapTargetSize.padded,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: alignment,
        child: Text(label, maxLines: 1, softWrap: false),
      ),
    );
  }
}
