import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/welcome_view_body.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key, this.onGetStarted});

  final VoidCallback? onGetStarted;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(body: WelcomeViewBody(onGetStarted: onGetStarted)),
    );
  }
}
