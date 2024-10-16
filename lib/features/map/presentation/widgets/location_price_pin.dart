import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';

class LocationPricePin extends StatelessWidget {
  final String price;
  final bool isOpen;
  final bool isDiscount;
  final bool isCheapest;
  const LocationPricePin({
    super.key,
    required this.price,
    required this.isOpen,
    this.isDiscount = false,
    this.isCheapest = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.cyprus,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              if (isDiscount) ...{
                SvgPicture.asset(
                  AppIcons.discount,
                )
              } else if (isCheapest) ...{
                SvgPicture.asset(
                  AppIcons.cheapest,
                )
              },
              Text(
                price,
                style: context.textTheme.titleMedium?.copyWith(color: AppColors.white),
              ),
            ],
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
              color: isOpen ? null : AppColors.cyprus,
            ),
          ),
        ),
      ],
    );
  }
}
