import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';
import 'app_action_chip_button.dart';

class AppSectionFilterHeader extends StatelessWidget {
  const AppSectionFilterHeader({
    super.key,
    required this.title,
    required this.sortLabel,
    required this.filterLabel,
    required this.onSortPressed,
    required this.onFilterPressed,
    this.isSortActive = false,
    this.isFilterActive = false,
  });

  static const String sortIconAsset = 'assets/icons/ic_sort.svg';
  static const String filterIconAsset = 'assets/icons/ic_filter.svg';

  final String title;
  final String sortLabel;
  final String filterLabel;
  final VoidCallback onSortPressed;
  final VoidCallback onFilterPressed;
  final bool isSortActive;
  final bool isFilterActive;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.semiBold18.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        AppActionChipButton(
          label: sortLabel,
          iconAsset: sortIconAsset,
          onPressed: onSortPressed,
          isActive: isSortActive,
        ),
        SizedBox(width: 12.w),
        AppActionChipButton(
          label: filterLabel,
          iconAsset: filterIconAsset,
          onPressed: onFilterPressed,
          isActive: isFilterActive,
        ),
      ],
    );
  }
}
