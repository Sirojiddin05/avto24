import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/features/map/presentation/widgets/location_price_pin.dart';

class FuelLocationPinWidget extends StatelessWidget {
  final String fuelType;
  final String price;
  final bool adjustSaturation;
  final bool isOpen;
  final bool isCheapest;
  final bool isDiscount;

  const FuelLocationPinWidget({
    super.key,
    required this.fuelType,
    this.isOpen = true,
    this.isCheapest = false,
    this.adjustSaturation = false,
    this.isDiscount = false,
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
          Container(
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 12,
                  offset: const Offset(0, 0),
                  color: AppColors.cyprus.withOpacity(.08),
                ),
              ],
            ),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(4),
            child: Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: getColor(),
              ),
              alignment: Alignment.center,
              child: SvgPicture.asset(
                getIcon(),
                color: getIconColor(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String getIcon() {
    if (fuelType == 'petrol') {
      return AppIcons.petrolLocation;
    }
    if (fuelType == 'methane') {
      return AppIcons.gasLocation;
    }
    if (fuelType == 'propane') {
      return AppIcons.gasLocation;
    }
    if (fuelType == 'diesel') {
      return AppIcons.dieselLocation;
    }
    return AppIcons.petrolLocation;
  }

  Color getColor() {
    if (!isOpen) {
      return AppColors.jungleMist;
    }
    if (fuelType == 'petrol') {
      return AppColors.dodgerBlue;
    }
    if (fuelType == 'methane') {
      return AppColors.limeGreen;
    }
    if (fuelType == 'propane') {
      return AppColors.internationOrange;
    }

    return AppColors.solitude1;
  }

  Color? getIconColor() {
    if (!isOpen && fuelType == 'diesel') {
      return AppColors.white;
    }
    return null;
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
