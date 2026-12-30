import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductDeliveryBanner extends StatelessWidget {
  const ProductDeliveryBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ext.promoBlush,
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(24.w, 11.r, 16.w, 11.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            spacing: 4.r,
            children: [
              Text(
                s.productDeliveryIn,
                style: AppTextStyles.semiBold14.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                s.productDeliveryTime,
                style: AppTextStyles.semiBold21.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
