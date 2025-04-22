import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:qltool/generated/l10n.dart';
import 'package:qltool/ui/page_home.dart';
import 'package:qltool/ui/page_jd_cookies.dart';
import 'package:qltool/ui/page_ql_app.dart';
import 'package:qltool/viewmodel/vm_ql.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();
  await ScreenUtil.ensureScreenSize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return ChangeNotifierProvider<QLViewModel>(
      lazy: false,
      create: (_) => QLViewModel(),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            useMaterial3: true,
          ),
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [
            Locale('en', 'US'),
            Locale('zh', 'CN'),
          ],
          initialRoute: HomePage.routeName,
          routes: {
            HomePage.routeName: (_) => const HomePage(),
            QLAppPage.routeName: (_) => const QLAppPage(),
            JDCookiesPage.routeName: (_) => const JDCookiesPage(),
          },
        );
      },
    );
  }
}
