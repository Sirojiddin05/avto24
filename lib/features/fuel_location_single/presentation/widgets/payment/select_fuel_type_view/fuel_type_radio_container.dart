import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_radio.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_fuel_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/cheapest_badge.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/not_available_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelTypeRadioContainer extends StatelessWidget {
  final StationColumnFuelEntity entity;
  final bool isSelected;
  final bool isAvailable;
  final bool isCheapest;
  final String discountPrice;
  const FuelTypeRadioContainer({
    super.key,
    required this.entity,
    required this.isSelected,
    required this.isAvailable,
    required this.isCheapest,
    required this.discountPrice,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: WCustomTappableButton(
        onTap: () {},
        rippleColor: AppColors.cyprus.withAlpha(20),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            // color: AppColors.white,
            border: Border.all(color: AppColors.solitude1, width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: isAvailable && !isCheapest ? 11 : 0),
                          child: Row(
                            children: [
                              Text("AI-80",
                                  style: context.textTheme.headlineMedium?.copyWith(color: AppColors.tangaroa)),
                              const SizedBox(width: 4),
                              SvgPicture.asset(isAvailable ? AppIcons.checkCircle : AppIcons.minusCircle),
                            ],
                          ),
                        ),
                        if (isAvailable) ...{if (isCheapest) CheapestBadge()} else NotAvailableBadge()
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text("12 800 UZS",
                            style: context.textTheme.headlineMedium?.copyWith(color: AppColors.tangaroa)),
                        if (discountPrice.isNotEmpty) ...{
                          const SizedBox(height: 2),
                          Text(
                            discountPrice,
                            style: context.textTheme.titleLarge?.copyWith(
                              fontSize: 12,
                              color: AppColors.amaranth,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: AppColors.amaranth,
                            ),
                          ),
                        },
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              WRadio(onChanged: (value) {}, value: true, groupValue: isSelected),
            ],
          ),
        ),
      ),
    );
  }
}
