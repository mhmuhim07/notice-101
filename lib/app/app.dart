import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';

class Notice101App extends StatelessWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Notice 101',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
      locale: context.locale,
      supportedLocales: context.supportedLocales,
      localizationsDelegates: context.localizationDelegates,
    );
  }
}
