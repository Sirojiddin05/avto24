import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/fuels_entity.dart';

class FuelTypeItem extends StatelessWidget {
  final FuelsEntity fuelsEntity;
  const FuelTypeItem({super.key, required this.fuelsEntity});

  String fuelIcon(String icon) {
    switch (icon) {
      case 'METHANE':
        return AppIcons.metan;
      case 'PROPANE':
        return AppIcons.propan;
      case 'DIESEL':
        return AppIcons.diesell;

      default:
        return AppIcons.fuelStation;
    }
  }

  Color colorFuel(String type) {
    switch (type) {
      case 'METHANE':
        return AppColors.limeGreen1.withOpacity(0.1);
      case 'PROPANE':
        return AppColors.internationOrange.withOpacity(0.1);
      case 'DIESEL':
        return AppColors.black.withOpacity(0.1);
      default:
        return AppColors.aliceBlue;
    }
  }

  Color colorIcon(String type) {
    switch (type) {
      case 'METHANE':
        return AppColors.limeGreen1;
      case 'PROPANE':
        return AppColors.internationOrange;
      case 'DIESEL':
        return AppColors.black;
      default:
        return AppColors.dodgerBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    bool cheapestOne = fuelsEntity.cheapest;
    bool notAvailable = !fuelsEntity.available;
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 16, 8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: ColorFiltered(
              colorFilter: ColorFilter.mode(
                  notAvailable ? Colors.grey : AppColors.transparent,
                  BlendMode.hue),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: ShapeDecoration(
                  color: colorFuel(fuelsEntity.type),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: SvgPicture.asset(
                  fuelIcon(fuelsEntity.type),
                  colorFilter: ColorFilter.mode(
                      colorIcon(fuelsEntity.type), BlendMode.srcIn),
                  width: 24,
                  height: 24,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    foregroundDecoration: BoxDecoration(
                      color: notAvailable
                          ? AppColors.white.withOpacity(.8)
                          : AppColors.transparent,
                    ),
                    child: Text(fuelsEntity.type,
                        style: context.textTheme.headlineMedium),
                  ),
                  const SizedBox(width: 4),
                  SvgPicture.asset(notAvailable
                      ? AppIcons.minusCircle
                      : AppIcons.checkCircle),
                ],
              ),
              const SizedBox(height: 2),
              if (notAvailable || cheapestOne)
                Container(
                  padding:
                      const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
                  decoration: BoxDecoration(
                    color: cheapestOne
                        ? AppColors.cyprus
                        : AppColors.amaranth.withOpacity(.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: cheapestOne
                      ? Row(
                          children: [
                            SvgPicture.asset(AppIcons.flash2),
                            const SizedBox(width: 2),
                            Text(
                              "Eng arzon",
                              style: context.textTheme.titleMedium?.copyWith(
                                  fontSize: 11, color: AppColors.white),
                            ),
                          ],
                        )
                      : Text(
                          "Hozirda yo‘q",
                          style: context.textTheme.titleMedium?.copyWith(
                              fontSize: 11, color: AppColors.amaranth),
                        ),
                ),
            ],
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.only(right: 16),
            foregroundDecoration: BoxDecoration(
              color: notAvailable
                  ? AppColors.white.withOpacity(.8)
                  : AppColors.transparent,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  fuelsEntity.price.toString(),
                  style: context.textTheme.headlineMedium,
                  textAlign: TextAlign.end,
                ),
                Text(
                  MyFunctions.getDate(context,
                      date: fuelsEntity.lastConfirmedAt),
                  style: context.textTheme.labelMedium
                      ?.copyWith(color: AppColors.blueBayoux),
                  textAlign: TextAlign.end,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
