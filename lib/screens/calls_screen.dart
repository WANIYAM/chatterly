// lib/screens/calls_screen.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text('Calls Screen (Next Step)', style: AppTheme.sectionHeading),
      ),
    );
  }
}