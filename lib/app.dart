import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/presentation/dashboard_theme.dart';

class TaskFlowApp extends StatelessWidget{
  const TaskFlowApp({super.key});

  @override
    Widget build(BuildContext context) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        title:"Task Flow",
        theme: AppTheme.lightTheme,
        home: const DashboardScreen(),
      );
    }
}
