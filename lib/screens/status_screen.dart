// lib/screens/status_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('Status Screen (Next Step)', style: AppTheme.sectionHeading),
      ),
    );
  }
}