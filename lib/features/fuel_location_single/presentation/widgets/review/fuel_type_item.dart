import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/gasoline_types_enum.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FuelTypeItem extends StatelessWidget {
  final FuelsEntity fuelsEntity;

  const FuelTypeItem({super.key, required this.fuelsEntity});

  @override
  Widget build(BuildContext context) {
    bool cheapestOne = fuelsEntity.cheapest;
    bool isAvailable = fuelsEntity.available;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
      child: Row(
        children: [
          SvgPicture.asset(fuelIcon(fuelsEntity.type, isAvailable), package: AppConstants.packageImage),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    foregroundDecoration: BoxDecoration(
                      color: isAvailable ? AppColors.transparent : AppColors.white.withOpacity(.8),
                    ),
                    child: Text(
                      MyFunctions.fuelType(fuelsEntity.type),
                      style: context.textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset(
                    isAvailable ? AppConstants.icons.checkCircle : AppConstants.icons.minusCircle,
                    package: AppConstants.packageImage,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              if (!isAvailable || cheapestOne)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                  decoration: BoxDecoration(
                    color: cheapestOne ? AppColors.cyprus : AppColors.amaranth.withOpacity(.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: cheapestOne && isAvailable
                      ? Row(
                          children: [
                            SvgPicture.asset(
                              AppConstants.icons.flash2,
                              package: AppConstants.packageImage,
                            ),
                            const SizedBox(width: 2),
                            Text(
                              context.localize(NavigatorLocaleKeys.the_cheapest),
                              style: context.textTheme.titleMedium?.copyWith(fontSize: 11, color: AppColors.white),
                            ),
                          ],
                        )
                      : Text(
                          context.localize(NavigatorLocaleKeys.not_exist_now),
                          style: context.textTheme.titleMedium?.copyWith(
                            fontSize: 11,
                            color: AppColors.amaranth,
                          ),
                        ),
                ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.only(right: 16),
            foregroundDecoration:
                BoxDecoration(color: isAvailable ? AppColors.transparent : AppColors.white.withOpacity(.8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  fuelsEntity.price.toString(),
                  style: context.textTheme.headlineMedium,
                  textAlign: TextAlign.end,
                ),
                Text(
                  MyFunctions.getDate(context, date: fuelsEntity.lastConfirmedAt),
                  style: context.textTheme.labelMedium?.copyWith(color: AppColors.blueBayoux),
                  textAlign: TextAlign.end,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String fuelIcon(String type, bool isActive) {
    String icon = OtherFuelTypes.getIcon(type, isActive);
    if (icon.isNotEmpty) {
      return icon;
    }
    icon = PetrolTypes.getIcon(isActive);
    return icon;
  }
}
