import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../generated/l10n.dart';
import '../manager/wishlist_cubit/wishlist_state.dart';
import 'wishlist_localization_ext.dart';

typedef WishlistFilterApplyCallback = void Function({
  required int? minRating,
  required WishlistPriceRange priceRange,
});

class WishlistFilterBottomSheet extends StatefulWidget {
  const WishlistFilterBottomSheet({
    super.key,
    required this.initialMinRating,
    required this.initialPriceRange,
    required this.onApply,
  });

  final int? initialMinRating;
  final WishlistPriceRange initialPriceRange;
  final WishlistFilterApplyCallback onApply;

  @override
  State<WishlistFilterBottomSheet> createState() =>
      _WishlistFilterBottomSheetState();
}

class _WishlistFilterBottomSheetState extends State<WishlistFilterBottomSheet> {
  static const List<int?> _ratingOptions = [null, 3, 4, 5];

  late int? _selectedMinRating;
  late WishlistPriceRange _selectedPriceRange;

  @override
  void initState() {
    super.initState();
    _selectedMinRating = widget.initialMinRating;
    _selectedPriceRange = widget.initialPriceRange;
  }

  void _handleReset() {
    setState(() {
      _selectedMinRating = null;
      _selectedPriceRange = WishlistPriceRange.all;
    });
  }

  void _handleApply() {
    widget.onApply(
      minRating: _selectedMinRating,
      priceRange: _selectedPriceRange,
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final ext = context.appColors;
    final s = S.of(context);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    s.filterTitle,
                    style: AppTextStyles.semiBold18.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _handleReset,
                  child: Text(
                    s.filterResetButton,
                    style: AppTextStyles.medium14.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Text(
              s.filterMinRatingLabel,
              style: AppTextStyles.semiBold14.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                for (final stars in _ratingOptions)
                  _FilterSelectableChip(
                    label: stars == null
                        ? s.filterAllOption
                        : s.filterRatingAndUp(stars),
                    isSelected: _selectedMinRating == stars,
                    borderColor: ext.chipBorder,
                    onTap: () => setState(() => _selectedMinRating = stars),
                  ),
              ],
            ),
            SizedBox(height: 16.h),
            Text(
              s.filterPriceRangeLabel,
              style: AppTextStyles.semiBold14.copyWith(
                color: colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 8.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                for (final range in WishlistPriceRange.values)
                  _FilterSelectableChip(
                    label: range.localizedLabel(s),
                    isSelected: _selectedPriceRange == range,
                    borderColor: ext.chipBorder,
                    onTap: () => setState(() => _selectedPriceRange = range),
                  ),
              ],
            ),
            SizedBox(height: 20.h),
            AppPrimaryButton(
              label: s.filterApplyButton,
              onPressed: _handleApply,
              height: 48.h,
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterSelectableChip extends StatelessWidget {
  const _FilterSelectableChip({
    required this.label,
    required this.isSelected,
    required this.borderColor,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: Material(
        color: isSelected ? colorScheme.primaryContainer : colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
          side: BorderSide(
            color: isSelected ? colorScheme.primary : borderColor,
            width: 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 14.w,
                vertical: 10.h,
              ),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style:
                      (isSelected
                              ? AppTextStyles.semiBold12
                              : AppTextStyles.regular12)
                          .copyWith(
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
