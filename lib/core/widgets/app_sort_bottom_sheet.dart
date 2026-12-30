import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../generated/l10n.dart';
import '../theme/app_text_styles.dart';
import '../utils/product_sort_filter.dart';

class AppSortBottomSheet extends StatelessWidget {
  const AppSortBottomSheet({
    super.key,
    required this.selectedOption,
    required this.onSelected,
  });

  final ProductSortOption selectedOption;
  final ValueChanged<ProductSortOption> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.sortByTitle,
              style: AppTextStyles.semiBold18.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 12.h),
            for (final option in ProductSortOption.values)
              _SortOptionTile(
                label: option.localizedLabel(s),
                isSelected: option == selectedOption,
                onTap: () {
                  onSelected(option);
                  Navigator.of(context).pop();
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _SortOptionTile extends StatelessWidget {
  const _SortOptionTile({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8.r),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 8.w,
              vertical: 10.h,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style:
                        (isSelected
                                ? AppTextStyles.semiBold14
                                : AppTextStyles.regular14)
                            .copyWith(
                              color: isSelected
                                  ? colorScheme.primary
                                  : colorScheme.onSurface,
                            ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_rounded,
                    size: 20.r,
                    color: colorScheme.primary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
