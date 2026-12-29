import 'package:material_ui/material_ui.dart';

import '../theme/app_text_styles.dart';

class AppAuthHeader extends StatelessWidget {
  const AppAuthHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Text(
      title,
      style: AppTextStyles.bold36.copyWith(color: colorScheme.onSurface),
    );
  }
}
