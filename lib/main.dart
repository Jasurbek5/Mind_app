import 'package:exa_app/1_lesson/provider/counter_view_model.dart';
import 'package:exa_app/2_lesson/view_model/products_view_model.dart';
import 'package:exa_app/3_dars/data/repository/mind_repository.dart';
import 'package:exa_app/3_dars/services/local_db_services.dart';
import 'package:exa_app/3_dars/ui/all_minds_page.dart';
import 'package:exa_app/3_dars/view_model/minds_view_model.dart';
import 'package:exa_app/3_dars/view_model/theme_provider.dart';
import 'package:exa_app/l10n/app_localizations.dart';
import 'package:exa_app/l10n/locale_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterViewModel()),
        ChangeNotifierProvider(create: (_) => ProductsViewModel()),
        ChangeNotifierProvider(
          create:
              (_) => MindsViewModel(
                mindRepository: MindRepository(db: LocalDatabase()),
              ),
        ),
        ChangeNotifierProvider(create: (_) => LocaleProvider()), // 🟢 Qo‘shildi
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(
      context,
    ); // 🟢 LocaleProvider olish

    return MaterialApp(
      title: 'Minds',
      debugShowCheckedModeBanner: false,
      locale: localeProvider.locale, // 🟢 Tanlangan til
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('uz'), Locale('ru')],
      theme: ThemeProvider.lightTheme,
      darkTheme: ThemeProvider.darkTheme,
      themeMode: Provider.of<ThemeProvider>(context).themeMode,

      home: AllMindsPage(),
      // WriteToDbPage(),
      // 1-lesson uchun HomePage()
      // 2-lesson uchun ProductPage()
      // 3-lesson uchun AllMindsPage()
    );
  }
}
