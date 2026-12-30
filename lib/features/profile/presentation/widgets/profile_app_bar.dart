import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';

class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({
    super.key,
    required this.title,
    required this.onBackPressed,
  });

  static const String backIconAsset = 'assets/icons/ic_back.svg';

  final String title;
  final VoidCallback onBackPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return SizedBox(
      height: 56.h,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
        child: Row(
          children: [
            Semantics(
              button: true,
              label: s.backTooltip,
              child: InkWell(
                onTap: onBackPressed,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: SvgPicture.asset(
                      backIconAsset,
                      width: 10.w,
                      height: 19.h,
                      matchTextDirection: true,
                      colorFilter: ColorFilter.mode(
                        colorScheme.onSurface,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.semiBold18.copyWith(
                  color: colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 48, height: 48),
          ],
        ),
      ),
    );
  }
}
