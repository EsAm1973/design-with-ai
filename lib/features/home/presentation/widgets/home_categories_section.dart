import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../generated/l10n.dart';
import '../../data/models/home_category_model.dart';
import 'home_localization_ext.dart';

class HomeCategoriesSection extends StatelessWidget {
  const HomeCategoriesSection({
    super.key,
    required this.categories,
    required this.onCategoryPressed,
  });

  final List<HomeCategoryModel> categories;
  final ValueChanged<HomeCategoryModel> onCategoryPressed;

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final ext = context.appColors;
    final isDark = theme.brightness == Brightness.dark;
    final s = S.of(context);
    final textScaler = MediaQuery.textScalerOf(context);
    final listHeight = 56.r + 4.h + textScaler.scale(18.sp) + 20.h;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(10.r),
        border: isDark ? Border.all(color: ext.cardBorder, width: 1) : null,
      ),
      child: SizedBox(
        height: listHeight,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 8.w,
            vertical: 8.h,
          ),
          itemCount: categories.length,
          separatorBuilder: (_, _) => SizedBox(width: 16.w),
          itemBuilder: (context, index) {
            final category = categories[index];
            final label = category.type.localizedLabel(s);
            return Semantics(
              button: true,
              label: label,
              child: InkWell(
                onTap: () => onCategoryPressed(category),
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  width: 56.r,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipOval(
                        child: Image.asset(
                          category.imagePath,
                          width: 56.r,
                          height: 56.r,
                          fit: BoxFit.cover,
                          cacheWidth: category.cacheSize,
                          cacheHeight: category.cacheSize,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.regular10.copyWith(
                          color: ext.categoryLabel,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
