import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'config/theme_manager.dart';
import 'core/utils/app_constants.dart';
import 'presentation/views/home_view.dart';
import 'presentation/views/project_views.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key, this.preferences});
  final SharedPreferences? preferences;
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  static const _key = 'portfolio.dark';
  late ThemeMode mode = switch (widget.preferences?.getBool(_key)) {
    true => ThemeMode.dark,
    false => ThemeMode.light,
    null => ThemeMode.system,
  };

  Future<void> changeMode(bool dark) async {
    setState(() => mode = dark ? ThemeMode.dark : ThemeMode.light);
    try {
      await widget.preferences?.setBool(_key, dark);
    } catch (error) {
      debugPrint('Could not save the theme: $error');
    }
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'My Portfolio | Ahmed Mohamed Ali',
    theme: portfolioTheme(Brightness.light),
    darkTheme: portfolioTheme(Brightness.dark),
    themeMode: mode,
    routes: {
      '/': (_) => HomeView(changeMode: changeMode),
      '/projects': (_) => ProjectIndex(changeMode: changeMode),
      for (final p in projects)
        '/projects/${p.slug}': (_) =>
            ProjectView(project: p, changeMode: changeMode),
    },
    onUnknownRoute: (_) =>
        MaterialPageRoute(builder: (_) => HomeView(changeMode: changeMode)),
  );
}
