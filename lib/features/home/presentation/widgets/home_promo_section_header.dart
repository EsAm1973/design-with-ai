import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_promo_action_button.dart';
import '../../../../generated/l10n.dart';

class HomePromoSectionHeader extends StatelessWidget {
  const HomePromoSectionHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
    required this.backgroundColor,
    required this.onViewAllPressed,
  });

  final String title;
  final String subtitle;
  final String iconAsset;
  final Color backgroundColor;
  final VoidCallback onViewAllPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final foreground = colorScheme.onPrimary;
    final s = S.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: 60.h),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(8.w, 8.h, 12.w, 8.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.medium16.copyWith(color: foreground),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        SvgPicture.asset(
                          iconAsset,
                          width: 16.r,
                          height: 16.r,
                          colorFilter: ColorFilter.mode(
                            foreground,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Flexible(
                          child: Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.regular12.copyWith(
                              color: foreground,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              AppPromoActionButton(
                label: s.viewAll,
                variant: AppPromoActionVariant.outlined,
                onPressed: onViewAllPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
