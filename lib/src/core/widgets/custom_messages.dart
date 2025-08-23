import 'package:flutter/material.dart';
import 'package:flutter_base/src/core/navigation/navigator.dart';

enum SnackKind { success, info, warning, error }

enum SnackPosition { bottom, top }

class AppSnackBar {
  AppSnackBar._();

  static void show(
    String message, {
    BuildContext? context,
    SnackKind kind = SnackKind.info,
    SnackPosition position = SnackPosition.top,
    String? actionLabel,
    VoidCallback? onAction,
    Duration? duration,
    bool dismissCurrent = true,
    Color? backgroundColor,
    Color? textColor,
    IconData? icon,
  }) {
    // Prefer provided context; else use your global navigator key.
    final ctx = context ?? Go.navigatorKey.currentContext;
    if (ctx == null) return;

    final theme = Theme.of(ctx);
    final messenger = ScaffoldMessenger.maybeOf(ctx);
    if (messenger == null) return;

    // Colors per kind (tuned for light/dark)
    final _Palette pal = _paletteFor(kind, theme);
    final Color bg = backgroundColor ?? pal.bg;
    final Color fg = textColor ?? pal.fg;
    final IconData ic = icon ?? pal.icon;

    if (dismissCurrent) messenger.clearSnackBars();

    // Top/bottom placement
    final EdgeInsets margin = (position == SnackPosition.top)
        ? EdgeInsets.fromLTRB(
            16,
            MediaQuery.of(ctx).padding.top + kToolbarHeight + 8,
            16,
            0,
          )
        : const EdgeInsets.all(16);

    final bar = SnackBar(
      content: Row(
        children: [
          Icon(ic, color: fg),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      action: (actionLabel != null && onAction != null)
          ? SnackBarAction(
              label: actionLabel,
              onPressed: onAction,
              textColor: fg.withOpacity(0.95),
            )
          : null,
      duration: duration ??
          Duration(milliseconds: message.length <= 40 ? 3000 : 5000),

      behavior: SnackBarBehavior.floating,

      /// 👇 Make sure it stays at the top
      margin: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(ctx).padding.top + 16, // below status bar
        16,
        MediaQuery.of(ctx).size.height - (MediaQuery.of(ctx).padding.top + 90),
      ),
      elevation: 2,
      dismissDirection: DismissDirection.horizontal,
      backgroundColor: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: pal.border),
      ),
    );

    messenger.showSnackBar(bar);
  }

  static _Palette _paletteFor(SnackKind kind, ThemeData theme) {
    final bool dark = theme.brightness == Brightness.dark;

    // You can swap these with your AppColors.* if you prefer
    switch (kind) {
      case SnackKind.success:
        return _Palette(
          bg: dark ? const Color(0xFF1E3A2F) : const Color(0xFFE8F7EF),
          fg: dark ? const Color(0xFFB7F0CF) : const Color(0xFF166C49),
          icon: Icons.check_circle_rounded,
          border: (dark ? const Color(0xFF2A5A49) : const Color(0xFFBFE9D7)),
        );
      case SnackKind.warning:
        return _Palette(
          bg: dark ? const Color(0xFF3A2F1E) : const Color(0xFFFFF7E6),
          fg: dark ? const Color(0xFFFFE4A6) : const Color(0xFF8A6D1C),
          icon: Icons.warning_amber_rounded,
          border: (dark ? const Color(0xFF6A521E) : const Color(0xFFFFE4B5)),
        );
      case SnackKind.error:
        return _Palette(
          bg: dark ? const Color(0xFF3A1E21) : const Color(0xFFFDEBEC),
          fg: dark ? const Color(0xFFFFC1C7) : const Color(0xFF8A1C25),
          icon: Icons.error_rounded,
          border: (dark ? const Color(0xFF6A2A31) : const Color(0xFFF7C6CC)),
        );
      case SnackKind.info:
        return _Palette(
          bg: dark ? const Color(0xFF1E2A3A) : const Color(0xFFEAF4FF),
          fg: dark ? const Color(0xFFB9D8FF) : const Color(0xFF153A75),
          icon: Icons.info_rounded,
          border: (dark ? const Color(0xFF2A4B6A) : const Color(0xFFBCDFFF)),
        );
    }
  }
}

class _Palette {
  final Color bg;
  final Color fg;
  final Color iconColor; // unused but kept if you want different icon tint
  final IconData icon;
  final Color border;
  const _Palette({
    required this.bg,
    required this.fg,
    required this.icon,
    required this.border,
  }) : iconColor = fg;
}
