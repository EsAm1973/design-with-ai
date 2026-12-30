import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';

class ProductSizeSelector extends StatelessWidget {
  const ProductSizeSelector({
    super.key,
    required this.sizes,
    required this.selectedSize,
    required this.onSizeSelected,
  });

  final List<String> sizes;
  final String selectedSize;
  final ValueChanged<String> onSizeSelected;

  @override
  Widget build(BuildContext context) {
    if (sizes.isEmpty) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;
    final s = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          s.productSizeLabel(selectedSize),
          style: AppTextStyles.semiBold14.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 4.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 4.h,
          children: [
            for (final size in sizes)
              _ProductSizeChip(
                label: size,
                isSelected: size == selectedSize,
                onTap: () => onSizeSelected(size),
              ),
          ],
        ),
      ],
    );
  }
}

class _ProductSizeChip extends StatelessWidget {
  const _ProductSizeChip({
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
    final ext = context.appColors;

    return Semantics(
      button: true,
      selected: isSelected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4.r),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Center(
            widthFactor: 1,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: isSelected ? ext.accentPink : Colors.transparent,
                borderRadius: BorderRadius.circular(4.r),
                border: Border.all(color: ext.accentPink, width: 1.5),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 8.w,
                  vertical: 6.r,
                ),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    label,
                    style: AppTextStyles.semiBold14.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimary
                          : ext.accentPink,
                    ),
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
