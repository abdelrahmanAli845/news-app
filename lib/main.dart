import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/providers/app_theme_provider.dart';
import 'package:news/search%20screen/search_screen.dart';
import 'package:news/ui/home/homeScreen.dart';
import 'package:news/utiles/app_routes.dart';
import 'package:news/utiles/app_theme.dart';
import 'package:provider/provider.dart';

import 'model/category.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('en', 'US'),
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => AppThemeProvider()),
        ],
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,

      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.homeRouteName) {
          return MaterialPageRoute(builder: (_) => HomeScreen());
        }
        if (settings.name == AppRoutes.searchRouteName) {
          final category = settings.arguments as Category;
          return MaterialPageRoute(
            builder: (_) => SearchScreen(category: category),
          );
        }
        return null;
      },

      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,
    );
  }
}
