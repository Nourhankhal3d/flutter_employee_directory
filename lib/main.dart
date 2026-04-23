import 'package:flutter/material.dart';
import 'utils/app_theme.dart';
import 'screens/employee_list_screen.dart';

void main() {
  runApp(const EmployeeDirectoryApp());
}

class EmployeeDirectoryApp extends StatelessWidget {
  const EmployeeDirectoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      theme: AppTheme.theme,
      debugShowCheckedModeBanner: false,
      home: EmployeeListScreen(),
    );
  }
}
