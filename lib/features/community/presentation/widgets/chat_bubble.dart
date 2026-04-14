import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Chat message bubble with support for text and system message variants.
class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.text,
    required this.senderName,
    required this.isMe,
    required this.isSystem,
    this.senderPhotoUrl,
    this.timestamp,
  });

  final String text;
  final String senderName;
  final bool isMe;
  final bool isSystem;
  final String? senderPhotoUrl;
  final DateTime? timestamp;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // ── System messages ──
    if (isSystem) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: (isDark ? AppColors.darkDivider : AppColors.lightDivider)
                  .withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              text,
              style: theme.textTheme.bodySmall?.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ),
      );
    }

    // ── Regular messages ──
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe)
            Padding(
              padding: const EdgeInsets.only(right: 8, bottom: 4),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: isDark ? AppColors.darkDivider : AppColors.lightDivider,
                backgroundImage: senderPhotoUrl != null ? NetworkImage(senderPhotoUrl!) : null,
                child: senderPhotoUrl == null
                    ? Text(
                        senderName.isNotEmpty ? senderName[0].toUpperCase() : '?',
                        style: TextStyle(fontSize: 10, color: isDark ? Colors.white70 : Colors.black54),
                      )
                    : null,
              ),
            ),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.7,
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isMe
                    ? (isDark ? AppColors.accentDark : AppColors.accent)
                    : (isDark ? AppColors.darkSurface : AppColors.lightCard),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: Radius.circular(isMe ? 16 : 4),
                  bottomRight: Radius.circular(isMe ? 4 : 16),
                ),
                border: isMe
                    ? null
                    : Border.all(
                        color: isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider,
                      ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isMe)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        senderName,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.accentDark
                              : AppColors.accent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  Text(
                    text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isMe
                          ? Colors.white
                          : (isDark
                              ? AppColors.darkText
                              : AppColors.lightText),
                    ),
                  ),
                  if (timestamp != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        _formatTime(timestamp!),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isMe
                              ? Colors.white.withValues(alpha: 0.7)
                              : (isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary),
                          fontSize: 10,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}