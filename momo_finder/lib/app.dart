import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'models/stall.dart';
import 'screens/main_shell.dart';
import 'screens/submit_stall_screen.dart';
import 'screens/stall_details_screen.dart';

class MomoFinderApp extends StatelessWidget {
  const MomoFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Momo Finder',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(
              builder: (_) => const MainShell(),
            );
          case '/submit-stall':
            return MaterialPageRoute(
              builder: (_) => const SubmitStallScreen(),
            );
          case '/stall-details':
            final stall = settings.arguments as Stall;
            return MaterialPageRoute(
              builder: (_) => StallDetailsScreen(stall: stall),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const MainShell(),
            );
        }
      },
    );
  }
}
