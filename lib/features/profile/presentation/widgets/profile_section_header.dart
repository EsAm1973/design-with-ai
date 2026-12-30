import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';

class ProfileSectionHeader extends StatelessWidget {
  const ProfileSectionHeader({
    super.key,
    required this.title,
    this.isPrimary = false,
  });

  final String title;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final style = isPrimary
        ? AppTextStyles.semiBold18
        : AppTextStyles.semiBold16;

    return Text(
      title,
      style: style.copyWith(color: Theme.of(context).colorScheme.onSurface),
      textAlign: TextAlign.start,
    );
  }
}
