import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

/// Icon paths copied from the design canvas (24x24 grid, stroke only).
/// Every icon in the app comes from here, so they match the mockup exactly.
abstract final class AppIcons {
  static const cart =
      'M3 4h2l2.4 10.2a1 1 0 0 0 1 .8h8.8a1 1 0 0 0 1-.8L20 8H6 M9 20a1 1 0 1 0 0-2 1 1 0 0 0 0 2z M17 20a1 1 0 1 0 0-2 1 1 0 0 0 0 2z';
  static const car =
      'M5 16v-5l2-5h10l2 5v5 M3 16h18 M5 16v2 M19 16v2 M7.5 13.5h.01 M16.5 13.5h.01';
  static const pulse =
      'M12 20s-7-4.4-7-10a4 4 0 0 1 7-2.6A4 4 0 0 1 19 10c0 5.6-7 10-7 10z';
  static const case_ = 'M4 8h16v11H4z M9 8V5h6v3 M4 13h16';
  static const leaf = 'M5 20c0-7 4-12 12-14 0 8-4 13-12 14z M5 20l7-7';
  static const receipt =
      'M7 3.5Q7 2 8.5 2h7Q17 2 17 3.5V21l-2-1.4-2 1.4-2-1.4-2 1.4-2-1.4V3.5z M9.5 7.5h5 M9.5 11.5h5 M9.5 15.5h3';
  static const fuel =
      'M4 21V5a1 1 0 0 1 1-1h8a1 1 0 0 1 1 1v16 M3 21h12 M14 10l3 2.5V18a1.5 1.5 0 0 0 3 0V8l-2-2';
  // Home: a soft dome roof over an arched door.
  static const home =
      'M4 10.5Q12 2 20 10.5V20a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1z M9.5 21v-5a2.5 2.5 0 0 1 5 0v5';
  // Folder: tab on top, and a sheet peeking out of the front.
  static const folder =
      'M2 8a2 2 0 0 1 2-2h5l2 2h9a2 2 0 0 1 2 2v9a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2z M2 12h20';
  // Camera: a squircle body with a bump on top and an offset lens.
  static const camera =
      'M3 9Q3 6 6 6h1.5l1.5-2h5l1.5 2H18Q21 6 21 9v8Q21 20 18 20H6Q3 20 3 17z M12 9.5a3.5 3.5 0 1 0 0 7 3.5 3.5 0 1 0 0-7z';
  // Stats: three bars with a trend line zig-zagging over them.
  static const stats =
      'M3 20h18 M6 16v-4 M11 16V6 M16 16v-6 M3.5 10.5l4-3 3 1.5 6-4.5 3.5 2.5';
  static const settings =
      'M12 15a3 3 0 1 0 0-6 3 3 0 0 0 0 6zM19.4 15a1.7 1.7 0 0 0 .3 1.8l.1.1a2 2 0 1 1-2.8 2.8l-.1-.1a1.7 1.7 0 0 0-1.8-.3 1.7 1.7 0 0 0-1 1.5V21a2 2 0 1 1-4 0v-.1a1.7 1.7 0 0 0-1.1-1.5 1.7 1.7 0 0 0-1.8.3l-.1.1a2 2 0 1 1-2.8-2.8l.1-.1a1.7 1.7 0 0 0 .3-1.8 1.7 1.7 0 0 0-1.5-1H3a2 2 0 1 1 0-4h.1a1.7 1.7 0 0 0 1.5-1.1 1.7 1.7 0 0 0-.3-1.8l-.1-.1a2 2 0 1 1 2.8-2.8l.1.1a1.7 1.7 0 0 0 1.8.3H9a1.7 1.7 0 0 0 1-1.5V3a2 2 0 1 1 4 0v.1a1.7 1.7 0 0 0 1 1.5 1.7 1.7 0 0 0 1.8-.3l.1-.1a2 2 0 1 1 2.8 2.8l-.1.1a1.7 1.7 0 0 0-.3 1.8V9a1.7 1.7 0 0 0 1.5 1H21a2 2 0 1 1 0 4h-.1a1.7 1.7 0 0 0-1.5 1z';
  static const scan =
      'M4 8V6a2 2 0 0 1 2-2h2M16 4h2a2 2 0 0 1 2 2v2M20 16v2a2 2 0 0 1-2 2h-2M8 20H6a2 2 0 0 1-2-2v-2 M8.5 12a3.5 3.5 0 1 0 7 0a3.5 3.5 0 1 0-7 0';
  static const back = 'M15 18l-6-6 6-6';
  static const forward = 'M9 18l6-6-6-6';
  static const plus = 'M12 5v14M5 12h14';
  static const pencil = 'M4 20h4L19 9l-4-4L4 16z M13.5 6.5l4 4';
  static const check = 'M5 12.5l4.5 4.5L19 7.5';
  static const more =
      'M4 12a1 1 0 1 0 2 0a1 1 0 1 0-2 0 M11 12a1 1 0 1 0 2 0a1 1 0 1 0-2 0 M18 12a1 1 0 1 0 2 0a1 1 0 1 0-2 0';
  static const gallery =
      'M3 5h18v14H3z M3 16l5-5 4 4 3-3 6 6 M14 8.5a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0-3 0';
}

/// Draws one design icon: a stroked 24x24 path scaled to [size].
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.path, {
    super.key,
    this.size = 22,
    this.color = const Color(0xFF0F2A24),
  });

  final String path;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _IconPainter(path: path, color: color),
    );
  }
}

class _IconPainter extends CustomPainter {
  _IconPainter({required this.path, required this.color});

  final String path;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(parseSvgPathData(path), paint);
  }

  @override
  bool shouldRepaint(_IconPainter old) =>
      old.path != path || old.color != color;
}
