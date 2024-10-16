import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/connector_status.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_image.dart';

class ChargeLocationPinWidget extends StatelessWidget {
  final String logo;
  final List<ConnectorStatus> statuses;
  final bool adjustSaturation;
  final String price;

  const ChargeLocationPinWidget({
    super.key,
    required this.logo,
    required this.statuses,
    this.adjustSaturation = false,
    this.price = '2700',
  });

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(createSaturationMatrix(adjustSaturation ? 0 : 1)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (price.isNotEmpty) ...{
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.cyprus,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    price,
                    style: context.textTheme.titleMedium?.copyWith(color: AppColors.white),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Align(
                    alignment: Alignment.center,
                    child: SvgPicture.asset(
                      AppIcons.locationPinBottom,
                    ),
                  ),
                ),
              ],
            )
          },
          CustomPaint(
            foregroundPainter: _StatusIconPainter(statuses: statuses),
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.white,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    offset: const Offset(0, 0),
                    color: AppColors.limeGreen.withOpacity(.08),
                  ),
                ],
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.all(9),
              child: Container(
                height: 30,
                width: 30,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.deepSkyBlue,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  AppIcons.union,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<double> createSaturationMatrix(double saturation) {
    double invSat = 1 - saturation;
    double r = 0.213 * invSat;
    double g = 0.715 * invSat;
    double b = 0.072 * invSat;

    return [
      r + saturation,
      g,
      b,
      0,
      0,
      r,
      g + saturation,
      b,
      0,
      0,
      r,
      g,
      b + saturation,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ];
  }
}

class _StatusIconPainter extends CustomPainter {
  final List<ConnectorStatus> statuses;
  _StatusIconPainter({required this.statuses});

  @override
  Future<void> paint(Canvas canvas, Size size) async {
    final x = size.width / 2;
    final y = size.height / 2;
    Rect rect = Rect.fromCircle(center: Offset(x, y), radius: 20);
    final List<Paint> paints = List.generate(statuses.length, (index) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..color = statuses[index].color
        ..strokeCap = StrokeCap.round
        ..shader
        ..strokeWidth = 3;

      return paint;
    });

    if (statuses.length > 1) {
      const availableSpace = 2 * pi;
      const indentSingleLength = pi / 12;
      final indentFullLength = statuses.length * indentSingleLength;
      final lengthOfStatus = (availableSpace - indentFullLength) / statuses.length;
      double startAngle = (3 * pi / 2) + indentSingleLength / 2;
      for (int i = 0; i < statuses.length; i++) {
        canvas.drawArc(
          rect,
          startAngle,
          lengthOfStatus, // Sweep angle (adjust as needed)
          false,
          paints[i],
        );
        startAngle = startAngle + lengthOfStatus + indentSingleLength;
      }
    } else {
      canvas.drawArc(
        rect,
        0,
        2 * pi, // Sweep angle (adjust as needed)
        false,
        paints[0],
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
