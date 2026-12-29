import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_themes.dart';
import 'generated/l10n.dart';

void main() {
  runApp(const StylishApp());
}

class StylishApp extends StatefulWidget {
  const StylishApp({
    super.key,
    this.themeMode = ThemeMode.system,
    this.locale,
    this.router,
  });

  final ThemeMode themeMode;
  final Locale? locale;
  final GoRouter? router;

  @override
  State<StylishApp> createState() => _StylishAppState();
}

class _StylishAppState extends State<StylishApp> {
  static const double _tabletBreakpoint = 600;

  late final GoRouter _router;
  late final bool _ownsRouter;

  @override
  void initState() {
    super.initState();
    _ownsRouter = widget.router == null;
    _router = widget.router ?? AppRouter.createRouter();
  }

  @override
  void dispose() {
    if (_ownsRouter) {
      _router.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      enableScaleWH: () => ScreenUtil().screenWidth < _tabletBreakpoint,
      enableScaleText: () => ScreenUtil().screenWidth < _tabletBreakpoint,
      builder: (context, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Stylish',
          theme: AppThemes.lightTheme(),
          darkTheme: AppThemes.darkTheme(),
          themeMode: widget.themeMode,
          locale: widget.locale,
          localizationsDelegates: const [
            S.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: S.delegate.supportedLocales,
          routerConfig: _router,
        );
      },
    );
  }
}
