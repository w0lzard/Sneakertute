import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakertute/models/cart.dart';
import 'package:sneakertute/pages/intro_page.dart';
import 'package:sneakertute/themes/theme.dart';
import 'package:sneakertute/themes/theme_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Cart()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) => MaterialApp(
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeProvider.themeMode,
        debugShowCheckedModeBanner: false,
        home: const IntroPage(),
      ),
    );
  }
}
