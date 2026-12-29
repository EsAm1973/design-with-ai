import 'package:material_ui/material_ui.dart';

import 'welcome_background_image.dart';
import 'welcome_bottom_overlay.dart';

class WelcomeViewBody extends StatelessWidget {
  const WelcomeViewBody({super.key, this.onGetStarted});

  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const WelcomeBackgroundImage(),
        LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [WelcomeBottomOverlay(onGetStarted: onGetStarted)],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
