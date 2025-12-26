import 'package:flutter/material.dart';
import 'package:hw6second/homePage.dart';


void main() => runApp(const TelegramApp());

class TelegramApp extends StatefulWidget {
  const TelegramApp({super.key});

  @override
  State<TelegramApp> createState() => _TelegramAppState();
}

class _TelegramAppState extends State<TelegramApp> {

  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme(bool value) {
    setState(() {
      _themeMode = value ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Telegram',

      themeMode: _themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF2AABEE),
        scaffoldBackgroundColor: Colors.grey.shade100,
        drawerTheme: const DrawerThemeData(backgroundColor: Colors.white),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFBB86FC),
      ),

      home: HomePage(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: toggleTheme,
      ),
    );
  }
}







