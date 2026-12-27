import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ContactAvatar extends StatelessWidget {
  final String imageUrl;
  final String name;
  final double size;
  final bool isOnline;
  final bool showBorder;

  const ContactAvatar({
    super.key,
    required this.imageUrl,
    required this.name,
    this.size = 52,
    this.isOnline = false,
    this.showBorder = false,
  });

  // Helper to get first letter for offline fallback
  String get _initial => name.isNotEmpty ? name[0].toUpperCase() : '?';

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Outer circle with optional Deep Violet border
        Container(
          width: size,
          height: size,
          padding: EdgeInsets.all(showBorder ? 2.5 : 0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.lavenderMist,
            border: showBorder
                ? Border.all(color: AppTheme.deepViolet, width: 2)
                : null,
          ),
          child: ClipOval(
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
              // Fallback if internet is off or URL fails (NFR-08)
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppTheme.lavenderMist,
                  alignment: Alignment.center,
                  child: Text(
                    _initial,
                    style: TextStyle(
                      fontSize: size * 0.4,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.deepViolet,
                    ),
                  ),
                );
              },
            ),
          ),
        ),

        // Soft Mint online dot at bottom-right
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.27,
              height: size * 0.27,
              decoration: BoxDecoration(
                color: AppTheme.softMint,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}