import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme_extension.dart';

class AppPageIndicator extends StatelessWidget {
  const AppPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
    this.activeWidth,
    this.activeHeight,
    this.inactiveSize,
    this.spacing,
    this.activeColor,
    this.inactiveColor,
    this.duration = const Duration(milliseconds: 220),
  });

  final int count;
  final int currentIndex;
  final double? activeWidth;
  final double? activeHeight;
  final double? inactiveSize;
  final double? spacing;
  final Color? activeColor;
  final Color? inactiveColor;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();

    final ext = context.appColors;
    final resolvedActiveColor = activeColor ?? ext.indicatorActive;
    final resolvedInactiveColor = inactiveColor ?? ext.indicatorInactive;
    final resolvedActiveWidth = activeWidth ?? 40.w;
    final resolvedActiveHeight = activeHeight ?? 8.h;
    final resolvedInactiveSize = inactiveSize ?? 10.r;
    final resolvedSpacing = spacing ?? 10.w;

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: resolvedSpacing,
      children: List<Widget>.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: duration,
          curve: Curves.easeOutCubic,
          width: isActive ? resolvedActiveWidth : resolvedInactiveSize,
          height: isActive ? resolvedActiveHeight : resolvedInactiveSize,
          decoration: BoxDecoration(
            color: isActive ? resolvedActiveColor : resolvedInactiveColor,
            borderRadius: BorderRadius.circular(100.r),
          ),
        );
      }),
    );
  }
}
