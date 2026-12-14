import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'portfolio_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences? preferences;
  try {
    preferences = await SharedPreferences.getInstance();
  } catch (error) {
    debugPrint('Theme storage is unavailable: $error');
  }
  runApp(PortfolioApp(preferences: preferences));
}
