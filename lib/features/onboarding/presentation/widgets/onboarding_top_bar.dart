import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class OnboardingTopBar extends StatelessWidget {
  const OnboardingTopBar({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.onSkip,
  });

  final int currentIndex;
  final int totalCount;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);
    final stepNumber = currentIndex + 1;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 17.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Semantics(
            label: s.onboardingStepSemantic(stepNumber, totalCount),
            excludeSemantics: true,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$stepNumber',
                      style: AppTextStyles.semiBold18.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: '/$totalCount',
                      style: AppTextStyles.semiBold18.copyWith(
                        color: ext.onboardingCounterMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          TextButton(
            onPressed: onSkip,
            style: TextButton.styleFrom(
              foregroundColor: colorScheme.onSurface,
              textStyle: AppTextStyles.semiBold18,
              minimumSize: const Size(48, 48),
              padding: EdgeInsetsDirectional.only(start: 12.w),
              alignment: AlignmentDirectional.centerEnd,
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            child: Text(s.onboardingSkip),
          ),
        ],
      ),
    );
  }
}
