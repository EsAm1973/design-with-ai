import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_action_chip_button.dart';
import '../../../../generated/l10n.dart';

class HomeFeaturedHeader extends StatelessWidget {
  const HomeFeaturedHeader({
    super.key,
    required this.onSortPressed,
    required this.onFilterPressed,
  });

  static const String sortIconAsset = 'assets/icons/ic_sort.svg';
  static const String filterIconAsset = 'assets/icons/ic_filter.svg';

  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Row(
      children: [
        Expanded(
          child: Text(
            s.allFeatured,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.semiBold18.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        AppActionChipButton(
          label: s.sortLabel,
          iconAsset: sortIconAsset,
          onPressed: onSortPressed,
        ),
        SizedBox(width: 12.w),
        AppActionChipButton(
          label: s.filterLabel,
          iconAsset: filterIconAsset,
          onPressed: onFilterPressed,
        ),
      ],
    );
  }
}
