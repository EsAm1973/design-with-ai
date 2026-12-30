import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductPolicyBadgesRow extends StatelessWidget {
  const ProductPolicyBadgesRow({super.key});

  static const String storePinIconAsset = 'assets/icons/ic_store_pin.svg';
  static const String vipLockIconAsset = 'assets/icons/ic_vip_lock.svg';
  static const String returnPolicyIconAsset =
      'assets/icons/ic_return_policy.svg';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Wrap(
      spacing: 8.w,
      runSpacing: 8.h,
      children: [
        _PolicyBadge(
          iconAsset: storePinIconAsset,
          label: s.productBadgeNearestStore,
        ),
        _PolicyBadge(iconAsset: vipLockIconAsset, label: s.productBadgeVip),
        _PolicyBadge(
          iconAsset: returnPolicyIconAsset,
          label: s.productBadgeReturnPolicy,
        ),
      ],
    );
  }
}

class _PolicyBadge extends StatelessWidget {
  const _PolicyBadge({required this.iconAsset, required this.label});

  final String iconAsset;
  final String label;

  @override
  Widget build(BuildContext context) {
    final ext = context.appColors;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4.r),
        border: Border.all(color: ext.chipBorder, width: 1),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(4.r),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4.w,
          children: [
            SvgPicture.asset(
              iconAsset,
              width: 16.r,
              height: 16.r,
              colorFilter: ColorFilter.mode(ext.chipBorder, BlendMode.srcIn),
              excludeFromSemantics: true,
            ),
            Text(
              label,
              style: AppTextStyles.medium10.copyWith(color: ext.chipBorder),
            ),
          ],
        ),
      ),
    );
  }
}
