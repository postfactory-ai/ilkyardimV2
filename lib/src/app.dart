import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/home_shell.dart';

class IlkYardimV2App extends StatelessWidget {
  const IlkYardimV2App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'İlk Yardım Uygulamaları',
      debugShowCheckedModeBanner: false,
      // Sistem temasını takip etmeyelim; her zaman "Acil Kırmızı" flagship temada kalalım.
      theme: AppTheme.emergencyDark(),
      themeMode: ThemeMode.dark,
      home: const HomeShell(),
    );
  }
}
