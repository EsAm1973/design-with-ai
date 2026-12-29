import 'package:material_ui/material_ui.dart';

import '../../data/models/onboarding_item_model.dart';
import '../widgets/onboarding_view_body.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({
    super.key,
    required this.items,
    this.onSkip,
    this.onGetStarted,
  });

  final List<OnboardingItemModel> items;
  final VoidCallback? onSkip;
  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = theme.brightness == Brightness.light
        ? theme.colorScheme.surface
        : theme.scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: OnboardingViewBody(
          items: items,
          onSkip: onSkip,
          onGetStarted: onGetStarted,
        ),
      ),
    );
  }
}
