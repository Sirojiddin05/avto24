import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Stack(
        children: [
          Container(
            margin: const EdgeInsets.only(bottom: 4),
            padding: const EdgeInsets.fromLTRB(0, 2, 6, 2),
            decoration: BoxDecoration(
              color: isOpen ? AppColors.cyprus : AppColors.jungleMist,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isOpen) ...{
                  if (isDiscount) ...[
                    const SizedBox(width: 2),
                    SvgPicture.asset(
                      AppConstants.icons.discount,
                      package: AppConstants.packageImage,
                    ),
                    const SizedBox(width: 2),
                  ] else if (isCheapest) ...{
                    const SizedBox(width: 4),
                    SvgPicture.asset(
                      AppConstants.icons.cheapest,
                      package: AppConstants.packageImage,
                    )
                  } else ...{
                    const SizedBox(width: 6),
                  },
                } else ...{
                  const SizedBox(width: 6),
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
                AppConstants.icons.locationPin,
                package: AppConstants.packageImage,
                color: isOpen ? null : AppColors.jungleMist,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
