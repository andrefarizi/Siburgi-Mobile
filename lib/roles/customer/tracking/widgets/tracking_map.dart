import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_icon.dart';
import '../../../../shared/widgets/ringed_avatar.dart';
import 'map_label.dart';

/// Peta statis dengan rute kurir, posisi pesanan, dan lokasi pengguna.
///
/// Semua koordinat memakai satuan gambar peta (lebar 505).
class TrackingMap extends StatelessWidget {
  // TODO: ganti dengan peta sungguhan saat API peta tersedia.
  const TrackingMap({super.key});

  static const imageWidth = 505.0;
  static const imageHeight = 694.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final unit = constraints.maxWidth / imageWidth;
        return SizedBox(
          height: imageHeight * unit,
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(AppImages.mapTracking, fit: BoxFit.cover),
              ),
              const Positioned.fill(
                child: CustomPaint(painter: _RoutePainter()),
              ),
              Positioned(
                left: 338 * unit,
                width: 138 * unit,
                top: 122 * unit,
                child: Column(
                  children: [
                    const FittedBox(child: MapLabel('Pesanan anda')),
                    SizedBox(height: 6 * unit),
                    SvgPicture.asset(
                      AppIllustrations.burgerFlat,
                      width: 60 * unit,
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 94 * unit,
                width: 132 * unit,
                top: 390 * unit,
                child: const FittedBox(child: MapLabel('Lokasi anda')),
              ),
              Positioned(
                left: 160 * unit - 58 * unit,
                top: 418 * unit,
                child: _BurgiPin(size: 116 * unit),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BurgiPin extends StatelessWidget {
  const _BurgiPin({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          AppIcon(AppIcons.location, size: size, color: AppColors.primary),
          Positioned(
            top: size * 0.17,
            child: RingedAvatar(image: AppImages.avatarBurgi, size: size * 0.5),
          ),
        ],
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  const _RoutePainter();

  static const _points = [
    Offset(406, 196),
    Offset(188, 126),
    Offset(254, 516),
    Offset(160, 520),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / TrackingMap.imageWidth;
    final path = Path()..moveTo(_points.first.dx, _points.first.dy);
    for (final point in _points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }
    canvas
      ..save()
      ..scale(unit)
      ..drawPath(
        path,
        Paint()
          ..color = AppColors.yellow
          ..style = PaintingStyle.stroke
          ..strokeWidth = 17
          ..strokeJoin = StrokeJoin.round,
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_RoutePainter oldDelegate) => false;
}
