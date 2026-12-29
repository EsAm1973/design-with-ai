import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_text_styles.dart';
import '../../../../generated/l10n.dart';
import 'social_auth_button.dart';

class AuthSocialSection extends StatelessWidget {
  const AuthSocialSection({
    super.key,
    this.onGooglePressed,
    this.onApplePressed,
    this.onFacebookPressed,
  });

  final VoidCallback? onGooglePressed;
  final VoidCallback? onApplePressed;
  final VoidCallback? onFacebookPressed;

  static void _noop() {}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final s = S.of(context);
    final googleCachePx = (24.r * MediaQuery.devicePixelRatioOf(context))
        .round();

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 20.h,
      children: [
        Text(
          s.orContinueWith,
          style: AppTextStyles.medium12.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 10.w,
          runSpacing: 10.h,
          children: [
            SocialAuthButton(
              size: 54.r,
              semanticLabel: s.continueWithGoogle,
              onPressed: onGooglePressed ?? _noop,
              icon: Image.asset(
                'assets/icons/ic_google.png',
                width: 24.r,
                height: 24.r,
                cacheWidth: googleCachePx > 0 ? googleCachePx : null,
                cacheHeight: googleCachePx > 0 ? googleCachePx : null,
                fit: BoxFit.contain,
                excludeFromSemantics: true,
              ),
            ),
            SocialAuthButton(
              size: 55.r,
              semanticLabel: s.continueWithApple,
              onPressed: onApplePressed ?? _noop,
              icon: SvgPicture.asset(
                'assets/icons/ic_apple.svg',
                width: 25.r,
                height: 25.r,
                colorFilter: ColorFilter.mode(
                  colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
                excludeFromSemantics: true,
              ),
            ),
            SocialAuthButton(
              size: 56.r,
              semanticLabel: s.continueWithFacebook,
              onPressed: onFacebookPressed ?? _noop,
              icon: SvgPicture.asset(
                'assets/icons/ic_facebook.svg',
                width: 26.r,
                height: 26.r,
                colorFilter: isDark
                    ? ColorFilter.mode(colorScheme.secondary, BlendMode.srcIn)
                    : null,
                excludeFromSemantics: true,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
