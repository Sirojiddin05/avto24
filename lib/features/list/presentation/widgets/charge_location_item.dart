import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/connector_status.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/saved_icon_container.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_custom_tappable_button.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_highlighted_text.dart';
import 'package:avto_24_navigator_package/features/list/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/location_card_data_row.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/location_connector_statuses_widget.dart';
import 'package:avto_24_navigator_package/features/list/presentation/widgets/location_data_divider_circle.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChargeLocationCard extends StatelessWidget {
  final LocationEntity location;
  final String highlightedTitle;
  final VoidCallback onTap;
  final bool hasSavedIcon;

  const ChargeLocationCard({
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
    return Container(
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
      child: WCustomTappableButton(
        onTap: onTap,
        rippleColor: context.theme.splashColor,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, hasSavedIcon ? 0 : 16, hasSavedIcon ? 0 : 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: hasSavedIcon ? 16 : 0),
                    child: LocationStatusesWidget(
                      connectorStatuses: List.generate(
                        location.connectorsStatus.length,
                        (index) {
                          final status = location.connectorsStatus[index];
                          return ConnectorStatus.fromString(status);
                        },
                      ),
                      logo: location.logo,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: hasSavedIcon ? 16 : 0),
                      child: HighlightedText(
                        allText: "${location.locationName} ${location.vendor.name}",
                        highlightedText: highlightedTitle,
                        textAlign: TextAlign.left,
                        maxLines: 2,
                      ),
                    ),
                  ),
                  if (hasSavedIcon) ...{
                    SavedUnSaveButton(
                      isDisabled: false,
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
                  if (powerTypes(context).isNotEmpty) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: context.themedIcons.power,
                      value: powerTypes(context),
                    ),
                  },
                  if (powerTypes(context).isNotEmpty && location.chargersCount > 0) ...{
                    const LocationDataDividerCircle(),
                  },
                  if (location.chargersCount > 0) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: context.themedIcons.station,
                      value:
                          "${location.chargersCount} ${context.localize(MyFunctions.getStationDueToQuantity(location.chargersCount))}",
                    ),
                  },
                  if ((location.chargersCount > 0 || powerTypes(context).isNotEmpty) && location.distance != -1) ...{
                    const LocationDataDividerCircle(),
                  },
                  if (location.distance != -1) ...{
                    LocationCardDataRow(
                      package: AppConstants.packageImage,
                      icon: context.themedIcons.runner,
                      // value: MyFunctions.getDistanceValue(location.distance),
                      value: context.watch<LanguageBloc>().getHasDynamicValueText(
                        MyFunctions.getDistanceValue(),
                        ["${location.distance}"],
                      ),
                    ),
                  }
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  String powerTypes(BuildContext context) {
    final powerTypes = location.maxElectricPowers.map((e) => '$e ${context.localize(NavigatorLocaleKeys.kW)}').toList();
    return powerTypes.join(', ');
  }
}
