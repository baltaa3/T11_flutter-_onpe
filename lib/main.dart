import 'package:flutter/material.dart';
import 'screens/home_shell.dart';
import 'theme/onpe_theme.dart';

void main() {
  runApp(const OnpeApp());
}

class OnpeApp extends StatelessWidget {
  const OnpeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ONPE Elecciones (demo)',
      debugShowCheckedModeBanner: false,
      theme: buildOnpeTheme(),
      home: const HomeShell(),
    );
  }
}
