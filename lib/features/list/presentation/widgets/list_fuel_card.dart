import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/gasoline_types_enum.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/common/presentation/widgets/location_status_badge.dart';
import 'package:i_watt_app/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_highlighted_text.dart';
import 'package:i_watt_app/features/list/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/list/presentation/widgets/location_card_data_row.dart';
import 'package:i_watt_app/features/list/presentation/widgets/location_data_divider_circle.dart';

class FuelLocationCard extends StatelessWidget {
  final LocationEntity location;
  final String highlightedTitle;
  final VoidCallback onTap;
  final bool hasSavedIcon;

  const FuelLocationCard({
    super.key,
    this.highlightedTitle = '',
    this.hasSavedIcon = false,
    required this.location,
    required this.onTap,
  });

  String getFirstThatNotEmpty(List<List<String>> stations) {
    for (final station in stations) {
      for (final power in station) {
        if (power.isNotEmpty) {
          return power.replaceAll(' ', '');
        }
      }
    }

    return '';
  }

  List<String> getList(List<List<String>> stations) {
    final List<String> list = [];
    for (final station in stations) {
      for (final power in station) {
        list.add(power.replaceAll(' ', ''));
      }
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return WCustomTappableButton(
      onTap: onTap,
      rippleColor: context.theme.splashColor,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: EdgeInsets.fromLTRB(16, hasSavedIcon ? 0 : 16, hasSavedIcon ? 0 : 16, 8),
        decoration: BoxDecoration(
          color: context.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 4),
              blurRadius: 6,
              spreadRadius: 0,
              color: AppColors.black.withOpacity(.05),
            ),
            BoxShadow(
              offset: const Offset(0, 1),
              blurRadius: 0,
              spreadRadius: 1,
              color: AppColors.black.withOpacity(.05),
            ),
            BoxShadow(
              offset: const Offset(0, 0),
              blurRadius: 0,
              spreadRadius: 1,
              color: AppColors.black.withOpacity(.05),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  margin: EdgeInsets.only(top: hasSavedIcon ? 16 : 0),
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: getColor(),
                    shape: const OvalBorder(
                      side: BorderSide(
                        color: AppColors.white, // AppColors.jungleMist
                        width: 4,
                        strokeAlign: BorderSide.strokeAlignInside,
                      ),
                    ),
                  ),
                  child: SvgPicture.asset(
                    icon,
                    height: 24,
                    width: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(top: hasSavedIcon ? 16 : 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        HighlightedText(
                          allText: "${location.name} ${location.legalName}",
                          highlightedText: highlightedTitle,
                          textAlign: TextAlign.left,
                          maxLines: 2,
                        ),
                        const SizedBox(height: 6),
                        LocationStatusBadge(isOpen: location.isOpenNow),
                      ],
                    ),
                  ),
                ),
                if (hasSavedIcon) ...{
                  SavedUnSaveButton(
                    location: location.copyWith(isFavorite: true),
                  ),
                },
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 1,
              decoration: BoxDecoration(color: context.theme.dividerColor),
              margin: const EdgeInsets.only(bottom: 8),
            ),
            Row(
              children: [
                if (fuelTypes.isNotEmpty) ...{
                  LocationCardDataRow(
                    icon: AppIcons.fuelPump,
                    value: fuelTypes,
                  ),
                },
                if (fuelTypes.isNotEmpty && location.spotsCount > 0) ...{
                  const LocationDataDividerCircle(),
                },
                if (location.spotsCount > 0) ...{
                  LocationCardDataRow(
                    icon: AppIcons.fuelStation,
                    value: "${location.spotsCount} ${MyFunctions.getSpotsDueToQuantity(location.spotsCount).tr()}",
                  ),
                },
                if ((location.spotsCount > 0 || fuelTypes.isNotEmpty) && location.distance != -1) ...{
                  const LocationDataDividerCircle(),
                },
                if (location.distance != -1) ...{
                  LocationCardDataRow(
                    icon: context.themedIcons.runner,
                    value: MyFunctions.getDistanceValue(location.distance),
                  ),
                }
              ],
            )
          ],
        ),
      ),
    );
  }

  String get fuelTypes {
    location.fuels.retainWhere((e) => e.contains('PETROL'));
    final powerTypes = location.fuels.map((e) {
      if (e.contains('PETROL')) {
        return PetrolTypes.getTitleFromKey(e);
      }
    }).toList();

    return powerTypes.join(', ');
  }

  String get icon {
    if (location.fuels.isEmpty) {
      return AppIcons.petrolLocation;
    }
    final first = location.fuels.first;
    if (first.contains('PETROL')) {
      return AppIcons.petrolLocation;
    }
    if (first.contains('METHANE') || first.contains('PROPANE')) {
      return AppIcons.gasLocation;
    }
    if (first.contains('DIESEL')) {
      return AppIcons.dieselLocation;
    }
    return AppIcons.petrolLocation;
  }

  Color getColor() {
    if (!location.isOpenNow) {
      return AppColors.jungleMist;
    }
    if (location.fuels.isEmpty) {
      return AppColors.dodgerBlue;
    }
    final first = location.fuels.first;
    if (first.contains('PETROL')) {
      return AppColors.dodgerBlue;
    }
    if (first.contains('METHANE')) {
      return AppColors.limeGreen;
    }
    if (first.contains('PROPANE')) {
      return AppColors.internationOrange;
    }
    return AppColors.solitude1;
  }
}
