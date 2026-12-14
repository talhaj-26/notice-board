import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'features/notices/presentation/screens/notices_screen.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/notices',
  routes: [
    GoRoute(path: '/', redirect: (_, _) => '/notices'),
    GoRoute(path: '/notices', builder: (_, _) => const NoticesScreen()),
  ],
);

class NoticeBoardApp extends ConsumerWidget {
  const NoticeBoardApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);

    return EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/lang',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      saveLocale: true,
      child: Builder(
        builder: (localizedContext) => MaterialApp.router(
          title: 'appTitle'.tr(),
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: themeMode,
          localizationsDelegates: [
            ...localizedContext.localizationDelegates,
            // Material/Cupertino/Widgets delegates that actually support
            // Bangla (the defaults bundled by easy_localization are English
            // only, which throws for bn).
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: localizedContext.supportedLocales,
          locale: localizedContext.locale,
          routerConfig: _router,
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
