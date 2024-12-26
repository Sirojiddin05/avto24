import 'package:flutter/material.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';

class CustomTabIndicator extends BoxDecoration {
  final BoxPainter _painter;

  CustomTabIndicator() : _painter = _TabIndicatorPainter();

  @override
  BoxPainter createBoxPainter([onChanged]) => _painter;
}

class _TabIndicatorPainter extends BoxPainter {
  final Paint _paint;

  _TabIndicatorPainter()
      : _paint = Paint()
          ..color = AppColors.dodgerBlue
          ..isAntiAlias = true;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration cfg) {
    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTRB(offset.dx, cfg.size!.height - 2, offset.dx + cfg.size!.width, cfg.size!.height),
        topLeft: const Radius.circular(5.0),
        topRight: const Radius.circular(5.0),
      ),
      _paint,
    );
  }
}
