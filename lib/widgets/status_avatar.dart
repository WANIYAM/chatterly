import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class StatusAvatar extends StatelessWidget {
  final String name;
  final String imageUrl;
  final bool isOwnStory;
  final bool isViewed;
  final bool isOnline;
  final VoidCallback onTap;

  const StatusAvatar({
    super.key,
    required this.name,
    required this.imageUrl,
    this.isOwnStory = false,
    this.isViewed = false,
    this.isOnline = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Unviewed story = Deep Violet ring, Viewed/Own = Lavender Mist ring
    final Color ringColor =
        (!isOwnStory && !isViewed) ? AppTheme.deepViolet : AppTheme.lavenderMist;

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: 14),
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: ringColor, width: 2),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppTheme.lavenderMist,
                          alignment: Alignment.center,
                          child: Text(
                            name[0].toUpperCase(),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.deepViolet,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // "+" badge for "You" OR Soft Mint dot for online friends
                if (isOwnStory)
                  Positioned(
                    right: -1,
                    bottom: -1,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: AppTheme.deepViolet,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.add,
                        size: 12,
                        color: Colors.white,
                      ),
                    ),
                  )
                else if (isOnline)
                  Positioned(
                    right: 1,
                    bottom: 1,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: AppTheme.softMint,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              name,
              style: AppTheme.supportingText.copyWith(
                color: AppTheme.charcoal,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}