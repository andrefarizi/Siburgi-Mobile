import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Latar hijau pucat dengan sisi bawah melengkung.
class CurvedHeader extends StatelessWidget {
  const CurvedHeader({super.key, required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: const CustomPaint(painter: _CurvedHeaderPainter()),
    );
  }
}

class _CurvedHeaderPainter extends CustomPainter {
  const _CurvedHeaderPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.pale;
    final radiusX = size.width * 0.6;
    final radiusY = size.width * 0.393;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawRect(Rect.fromLTRB(0, 0, size.width, size.height - radiusY), paint)
      ..drawOval(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height - radiusY),
          width: radiusX * 2,
          height: radiusY * 2,
        ),
        paint,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_CurvedHeaderPainter oldDelegate) => false;
}
