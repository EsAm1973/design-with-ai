import 'dart:math' as math;

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SocialAuthButton extends StatelessWidget {
  const SocialAuthButton({
    super.key,
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.size,
  });

  final Widget icon;
  final String semanticLabel;
  final VoidCallback onPressed;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedSize = math.max(48.0, size ?? 54.r);

    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: colorScheme.primaryContainer,
        shape: CircleBorder(
          side: BorderSide(color: colorScheme.primary, width: 1),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: resolvedSize,
            height: resolvedSize,
            child: Center(child: icon),
          ),
        ),
      ),
    );
  }
}
