import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../generated/l10n.dart';

class MainShellView extends StatelessWidget {
  const MainShellView({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _onTabSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: navigationShell.currentIndex,
        onTap: _onTabSelected,
        homeLabel: s.navHome,
        wishlistLabel: s.navWishlist,
        cartLabel: s.navCart,
        searchLabel: s.navSearch,
        settingLabel: s.navSetting,
      ),
    );
  }
}
