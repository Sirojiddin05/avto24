import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/station_column_fuel_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/presentation/widgets/payment/select_fuel_type_view/fuel_type_radio_container.dart';
import 'package:flutter/material.dart';

class FuelRowContainer extends StatelessWidget {
  final StationColumnEntity entity;
  const FuelRowContainer({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 6,
              spreadRadius: 0,
              color: AppColors.black.withValues(alpha: .05),
            ),
            BoxShadow(
              offset: Offset(0, 1),
              blurRadius: 0,
              spreadRadius: 1,
              color: AppColors.black.withValues(alpha: .05),
            ),
            BoxShadow(
              offset: Offset(0, 4),
              blurRadius: 6,
              spreadRadius: 1,
              color: AppColors.black.withValues(alpha: .05),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Kolonka", style: context.textTheme.headlineSmall?.copyWith(color: AppColors.raven)),
                Text(entity.name,
                    style: context.textTheme.displayLarge?.copyWith(color: AppColors.cyprus, fontSize: 32)),
              ],
            ),
            const SizedBox(height: 4),
            SizedBox(
              height: 278,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (int i = 0; i < entity.fuels.length; i++) ...{
                          FuelTypeRadioContainer(
                            isSelected: i == 3,
                            isAvailable: i != 2,
                            isCheapest: i == 0,
                            discountPrice: i == 1 ? '15 800 UZS' : '',
                            entity: entity.fuels[i],
                          ),
                        },
                      ],
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    child: Container(
                      height: entity.fuels.length > 4 ? 16 : 0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.white,
                            AppColors.white.withValues(alpha: .4),
                            AppColors.white.withValues(alpha: 0)
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      height: entity.fuels.length > 4 ? 16 : 0,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            AppColors.white,
                            AppColors.white.withValues(alpha: .4),
                            AppColors.white.withValues(alpha: 0)
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
