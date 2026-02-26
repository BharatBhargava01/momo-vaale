import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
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
      routes: {
        '/': (_) => const MainShell(),
        '/submit-stall': (_) => const SubmitStallScreen(),
        '/stall-details': (_) => const StallDetailsScreen(),
      },
    );
  }
}
