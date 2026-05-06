import 'package:flutter/material.dart';
import 'package:imovies/app/app_router.dart';
import 'package:imovies/core/utils/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      showPerformanceOverlay: false,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.Theme,
      onGenerateRoute: AppRouter.onGenerateRoute,
    );
  }
}
