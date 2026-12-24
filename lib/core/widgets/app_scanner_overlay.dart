import 'package:flutter/material.dart';

class AppScannerOverlay extends StatefulWidget {
  const AppScannerOverlay({
    super.key,
    required this.scanWindow,
    this.cornerColor = Colors.white,
    this.scanLineColor = const Color(0xFF70E0FF),
    this.dimColor = const Color(0x8C000000),
  });

  final Rect scanWindow;
  final Color cornerColor;
  final Color scanLineColor;
  final Color dimColor;

  @override
  State<AppScannerOverlay> createState() => _AppScannerOverlayState();
}

class _AppScannerOverlayState extends State<AppScannerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: _ScannerOverlayPainter(
            scanWindow: widget.scanWindow,
            animation: _controller,
            cornerColor: widget.cornerColor,
            scanLineColor: widget.scanLineColor,
            dimColor: widget.dimColor,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  _ScannerOverlayPainter({
    required this.scanWindow,
    required this.animation,
    required this.cornerColor,
    required this.scanLineColor,
    required this.dimColor,
  }) : super(repaint: animation);

  final Rect scanWindow;
  final Animation<double> animation;
  final Color cornerColor;
  final Color scanLineColor;
  final Color dimColor;

  @override
  void paint(Canvas canvas, Size size) {
    final roundedWindow = RRect.fromRectAndRadius(
      scanWindow,
      const Radius.circular(24),
    );
    final mask = Path.combine(
      PathOperation.difference,
      Path()..addRect(Offset.zero & size),
      Path()..addRRect(roundedWindow),
    );
    canvas.drawPath(mask, Paint()..color = dimColor);

    _drawCorners(canvas);
    _drawScanLine(canvas);
  }

  void _drawCorners(Canvas canvas) {
    const length = 28.0;
    const inset = 1.0;
    final left = scanWindow.left + inset;
    final top = scanWindow.top + inset;
    final right = scanWindow.right - inset;
    final bottom = scanWindow.bottom - inset;
    final path = Path()
      ..moveTo(left, top + length)
      ..lineTo(left, top + 8)
      ..quadraticBezierTo(left, top, left + 8, top)
      ..lineTo(left + length, top)
      ..moveTo(right - length, top)
      ..lineTo(right - 8, top)
      ..quadraticBezierTo(right, top, right, top + 8)
      ..lineTo(right, top + length)
      ..moveTo(right, bottom - length)
      ..lineTo(right, bottom - 8)
      ..quadraticBezierTo(right, bottom, right - 8, bottom)
      ..lineTo(right - length, bottom)
      ..moveTo(left + length, bottom)
      ..lineTo(left + 8, bottom)
      ..quadraticBezierTo(left, bottom, left, bottom - 8)
      ..lineTo(left, bottom - length);

    canvas.drawPath(
      path,
      Paint()
        ..color = cornerColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _drawScanLine(Canvas canvas) {
    final progress = Curves.easeInOut.transform(animation.value);
    final top = scanWindow.top + 12;
    final bottom = scanWindow.bottom - 12;
    final y = top + (bottom - top) * progress;
    final start = scanWindow.left + 16;
    final end = scanWindow.right - 16;
    final lineRect = Rect.fromLTRB(start, y - 2, end, y + 2);
    final paint = Paint()
      ..shader = LinearGradient(
        colors: [
          scanLineColor.withValues(alpha: 0),
          scanLineColor.withValues(alpha: 0.24),
          Colors.white.withValues(alpha: 0.52),
          scanLineColor.withValues(alpha: 0.24),
          scanLineColor.withValues(alpha: 0),
        ],
        stops: const [0, 0.18, 0.5, 0.82, 1],
      ).createShader(lineRect)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(start, y), Offset(end, y), paint);
  }

  @override
  bool shouldRepaint(covariant _ScannerOverlayPainter oldDelegate) {
    return oldDelegate.scanWindow != scanWindow ||
        oldDelegate.cornerColor != cornerColor ||
        oldDelegate.scanLineColor != scanLineColor ||
        oldDelegate.dimColor != dimColor;
  }
}
