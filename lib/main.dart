import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zikola_project/Core/routing/app_router.dart';
import 'package:zikola_project/Core/utils/app_theme.dart';
import 'package:zikola_project/generated/l10n.dart';

void main() {
  runApp(const ZikolaProject());
}

class ZikolaProject extends StatelessWidget {
  const ZikolaProject({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        locale: const Locale('en'),
        localizationsDelegates: [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        theme: AppTheme.getLightTheme,
        routerConfig: AppRouter.router,
      ),
    );
  }
}
