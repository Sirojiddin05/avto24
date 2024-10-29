import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_locations_bloc/map_locations_bloc.dart';
import 'package:i_watt_app/features/map/presentation/widgets/facilities_sheet.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_sheet.dart';
import 'package:i_watt_app/features/map/presentation/widgets/quick_filter_row.dart';
import 'package:i_watt_app/features/map/presentation/widgets/working_mode_sheet.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class MapQuickFilters extends StatelessWidget {
  final AnimationController headerSizeController;

  const MapQuickFilters({
    super.key,
    required this.headerSizeController,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      left: 10,
      bottom: 0,
      child: SizeTransition(
        axisAlignment: -1,
        sizeFactor: headerSizeController,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: context.padding.bottom + 12,
          ),
          child: Row(
            children: [
              Expanded(
                child: QuickFilterWidget(
                  title: LocaleKeys.fuel.tr(),
                  icon: AppIcons.fuel,
                  onTap: () {
                    final petrol = context.read<MapLocationsBloc>().state.selectedPetrolTypes;
                    final otherFuelTypes = context.read<MapLocationsBloc>().state.selectedOtherFuelTypes;
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) {
                        return FuelTypesSheet(
                          selectedPetrol: petrol,
                          selectedOtherFuelTypes: otherFuelTypes,
                          onFuelTypesChanged: (List<String> selectedPetrol, List<String> selectedOtherFuelTypes) {
                            print('selectedOtherFuelTypes $selectedOtherFuelTypes');
                            print('selectedPetrol $selectedPetrol');
                            context.read<MapLocationsBloc>().add(
                                  LocationsFilteredByFuelTypes(
                                    petrolTypes: selectedPetrol,
                                    otherFuelTypes: selectedOtherFuelTypes,
                                  ),
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              Expanded(
                child: StreamBuilder<Object>(
                    stream: null,
                    builder: (context, snapshot) {
                      return QuickFilterWidget(
                        title: LocaleKeys.all.tr(),
                        icon: AppIcons.clock,
                        onTap: () {
                          final selectedWorkingModes = context.read<MapLocationsBloc>().state.selectedWorkingModes;
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            useRootNavigator: true,
                            backgroundColor: Colors.transparent,
                            builder: (ctx) {
                              return WorkingModeSheet(
                                selectedWorkingModes: selectedWorkingModes,
                                onWorkingModeChanged: (List<String> modes) {
                                  context.read<MapLocationsBloc>().add(
                                        FuelLocationsFilteredByWorkingModes(
                                          workingModes: modes,
                                        ),
                                      );
                                },
                              );
                            },
                          );
                        },
                      );
                    }),
              ),
              Expanded(
                child: QuickFilterWidget(
                  title: LocaleKeys.facilities.tr(),
                  icon: AppIcons.wc,
                  onTap: () {
                    final selectedFacilities = context.read<MapLocationsBloc>().state.selectedFacilities;
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) {
                        return FacilityTypesSheet(
                          selectedFacilityTypes: selectedFacilities,
                          onFacilityTypesChanged: (facilities) {
                            context.read<MapLocationsBloc>().add(
                                  LocationsFilteredByFacilities(facilities: facilities),
                                );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
