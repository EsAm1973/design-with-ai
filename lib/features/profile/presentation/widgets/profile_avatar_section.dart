import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../generated/l10n.dart';

class ProfileAvatarSection extends StatelessWidget {
  const ProfileAvatarSection({
    super.key,
    required this.avatarAssetPath,
    required this.onEditPressed,
    this.enabled = true,
  });

  static const String editIconAsset = 'assets/icons/ic_edit_profile.svg';
  static const double _tapTargetSize = 48;

  final String avatarAssetPath;
  final VoidCallback onEditPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final s = S.of(context);
    final avatarSize = 96.r;
    final badgeSize = 32.r;
    final badgeTapOffset = (_tapTargetSize - badgeSize) / 2;

    return Center(
      child: SizedBox(
        width: avatarSize,
        height: avatarSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            ClipOval(
              child: Image.asset(
                avatarAssetPath,
                width: avatarSize,
                height: avatarSize,
                fit: BoxFit.cover,
                cacheWidth: 288,
                cacheHeight: 288,
              ),
            ),
            PositionedDirectional(
              end: -7.r - badgeTapOffset,
              bottom: -2.r - badgeTapOffset,
              child: Semantics(
                button: true,
                enabled: enabled,
                label: s.profileEditPhotoTooltip,
                child: InkWell(
                  onTap: enabled ? onEditPressed : null,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: _tapTargetSize,
                    height: _tapTargetSize,
                    child: Center(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: colorScheme.secondary,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 3,
                          ),
                        ),
                        child: SizedBox(
                          width: badgeSize,
                          height: badgeSize,
                          child: Center(
                            child: SvgPicture.asset(
                              editIconAsset,
                              width: 14.r,
                              height: 14.5.r,
                              colorFilter: ColorFilter.mode(
                                colorScheme.onSecondary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
