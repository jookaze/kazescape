import 'package:flutter/material.dart';

import 'core/theme/theme.dart';
import 'pages/auth/login_page.dart';

class KazeScapeApp extends StatelessWidget {
  const KazeScapeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KazeScape 2014',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const LoginPage(),
    );
  }
}
