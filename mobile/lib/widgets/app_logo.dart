import 'package:flutter/material.dart';

import '../app_theme.dart';

/// Kaitly logo: a dark tile with a mint folder, a receipt sliding into it,
/// and a small sparkle. The idea: a photo of a receipt goes straight into a folder.
/// Drawn in code (no image asset), on a 100x100 grid scaled to [size].
/// The same geometry is in assets/logo.svg for the store and web.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size.square(size),
      painter: _LogoPainter(),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    canvas.scale(s);

    // Dark tile.
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 100, 100),
        const Radius.circular(28),
      ),
      Paint()..color = AppColors.ink,
    );

    // Receipt, tilted, sliding out of the folder.
    canvas.save();
    canvas.translate(50, 40);
    canvas.rotate(0.14);
    canvas.translate(-50, -40);
    final receipt = Path()
      ..moveTo(34, 18)
      ..lineTo(66, 18)
      ..lineTo(66, 58)
      ..lineTo(60, 54)
      ..lineTo(54, 58)
      ..lineTo(48, 54)
      ..lineTo(42, 58)
      ..lineTo(34, 54)
      ..close();
    canvas.drawPath(receipt, Paint()..color = Colors.white);
    final line = Paint()
      ..color = AppColors.mint
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(40, 27), const Offset(60, 27), line);
    canvas.drawLine(const Offset(40, 35), const Offset(56, 35), line);
    canvas.restore();

    // Folder back (darker green), with its tab.
    final back = Path()
      ..moveTo(18, 44)
      ..lineTo(18, 42)
      ..quadraticBezierTo(18, 38, 22, 38)
      ..lineTo(42, 38)
      ..lineTo(48, 44)
      ..lineTo(82, 44)
      ..lineTo(82, 46)
      ..lineTo(18, 46)
      ..close();
    canvas.drawPath(back, Paint()..color = AppColors.green);

    // Folder front (mint), covering the receipt's lower part.
    final front = Path()
      ..moveTo(18, 50)
      ..lineTo(82, 50)
      ..lineTo(82, 76)
      ..quadraticBezierTo(82, 82, 76, 82)
      ..lineTo(24, 82)
      ..quadraticBezierTo(18, 82, 18, 76)
      ..close();
    canvas.drawPath(front, Paint()..color = AppColors.mint);

    // Four-point sparkle, top-right.
    final sparkle = Path()
      ..moveTo(84, 8)
      ..quadraticBezierTo(85, 15, 92, 16)
      ..quadraticBezierTo(85, 17, 84, 24)
      ..quadraticBezierTo(83, 17, 76, 16)
      ..quadraticBezierTo(83, 15, 84, 8)
      ..close();
    canvas.drawPath(sparkle, Paint()..color = AppColors.mint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
