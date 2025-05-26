import 'dart:math';

import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/images_asset_bundle_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/enums/connector_status.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/location_price_pin.dart';

class ChargeLocationPinWidget extends StatefulWidget {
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
  State<ChargeLocationPinWidget> createState() => _ChargeLocationPinWidgetState();
}

class _ChargeLocationPinWidgetState extends State<ChargeLocationPinWidget> {
  @override
  void initState() {
    SvgPicture.string(getIcon());
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return ColorFiltered(
      colorFilter: ColorFilter.matrix(createSaturationMatrix(widget.adjustSaturation ? 0 : 1)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (widget.price.isNotEmpty) ...{
            LocationPricePin(
              price: widget.price,
              isOpen: widget.isOpen,
              isCheapest: widget.isCheapest,
              isDiscount: widget.isDiscount,
            ),
          },
          CustomPaint(
            foregroundPainter: _StatusIconPainter(statuses: widget.statuses, isOpen: widget.isOpen),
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
                  color: widget.isOpen ? AppColors.deepSkyBlue : AppColors.jungleMist,
                ),
                alignment: Alignment.center,
                child: SvgPicture.string(
                  "packages/${AppConstants.packageName}/${getIcon()}",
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

  String getIcon(){
    if(widget.isFastCharger){
      return '''<svg width="20" height="24" viewBox="0 0 20 24" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M8 10.9994H14.5273L11.6176 20.4878L19.6667 9.9763H13.1394L16.0491 0.487793L8 10.9994Z" fill="white"/>
<path d="M0 13.9994H6.52731L3.61759 23.4878L11.6667 12.9763H5.13936L8.0491 3.48779L0 13.9994Z" fill="white"/>
</svg>''';
    }
    return '''<svg width="12" height="20" viewBox="0 0 12 20" fill="none" xmlns="http://www.w3.org/2000/svg">
<path d="M0.166992 10.5114H6.69431L3.78459 19.9998L11.8337 9.48832H5.30635L8.21609 -0.000183105L0.166992 10.5114Z" fill="white"/>
</svg>''';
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
