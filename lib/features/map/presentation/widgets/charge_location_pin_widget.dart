import 'dart:math';

import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/connector_status.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/location_price_pin.dart';

class ChargeLocationPinWidget extends StatelessWidget {
  final List<ConnectorStatus> statuses;
  final bool adjustSaturation;
  final String price;
  final bool isCheapest;
  final bool isDiscount;
  final bool isOpen;
  final bool isFastCharger;

  const ChargeLocationPinWidget({
    super.key,
    required this.statuses,
    this.adjustSaturation = false,
    this.isOpen = true,
    this.isCheapest = false,
    this.isDiscount = false,
    this.isFastCharger = false,
    this.price = '',
  });

  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(createSaturationMatrix(adjustSaturation ? 0 : 1)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (price.isNotEmpty) ...{
            LocationPricePin(
              price: price,
              isOpen: isOpen,
              isCheapest: isCheapest,
              isDiscount: isDiscount,
            ),
          },
          CustomPaint(
            foregroundPainter: _StatusIconPainter(statuses: statuses, isOpen: isOpen),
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
              padding: const EdgeInsets.all(9),
              child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isOpen ? AppColors.deepSkyBlue : AppColors.jungleMist,
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  "packages/${AppConstants.packageName}/${isFastCharger ? AppIcons.twoUnions : AppIcons.union}",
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
  final bool isOpen;
  _StatusIconPainter({required this.statuses, required this.isOpen});

  @override
  Future<void> paint(Canvas canvas, Size size) async {
    final x = size.width / 2;
    final y = size.height / 2;
    Rect rect = Rect.fromCircle(center: Offset(x, y), radius: 20);
    final List<Paint> paints = List.generate(statuses.length, (index) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..shader
        ..strokeWidth = 3;
      paint.color = isOpen ? statuses[index].color : AppColors.jungleMist;
      return paint;
    });

    if (statuses.isEmpty) {
      return;
    }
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
      return;
    }
    canvas.drawArc(
      rect,
      0,
      2 * pi, // Sweep angle (adjust as needed)
      false,
      paints[0],
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
