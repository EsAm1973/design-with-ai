import 'package:material_ui/material_ui.dart';

class WelcomeBackgroundImage extends StatelessWidget {
  const WelcomeBackgroundImage({super.key});

  static const String assetPath = 'assets/images/welcome_background.jpg';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final cacheWidth = (screenWidth * devicePixelRatio).round().clamp(1, 1600);

    return Image.asset(
      assetPath,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      alignment: Alignment.center,
      cacheWidth: cacheWidth,
      excludeFromSemantics: true,
    );
  }
}
