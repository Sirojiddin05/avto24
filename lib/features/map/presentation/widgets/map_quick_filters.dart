import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/working_mode_enum.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/facilities_bloc/facilities_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/facilities_sheet.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/fuel_sheet.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/quick_filter_row.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/working_mode_sheet.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';

class MapQuickFilters extends StatefulWidget {
  final AnimationController headerSizeController;

  const MapQuickFilters({
    super.key,
    required this.headerSizeController,
  });

  @override
  State<MapQuickFilters> createState() => _MapQuickFiltersState();
}

class _MapQuickFiltersState extends State<MapQuickFilters> {
  @override
  void didChangeDependencies() {
    context.locale.languageCode;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 10,
      left: 10,
      bottom: 0,
      child: SizeTransition(
        axisAlignment: -1,
        sizeFactor: widget.headerSizeController,
        child: Padding(
          padding: EdgeInsets.only(
            bottom: context.padding.bottom + 12,
          ),
          child: Row(
            children: [
              Expanded(
                child: QuickFilterWidget(
                  package: AppConstants.packageImage,
                  title: context.localize(NavigatorLocaleKeys.fuel),
                  icon: AppConstants.icons.fuel,
                  onTap: () {
                    final petrol = context.read<MapBloc>().state.selectedPetrolTypes;
                    final otherFuelTypes = context.read<MapBloc>().state.selectedOtherFuelTypes;
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      useRootNavigator: true,
                      backgroundColor: Colors.transparent,
                      builder: (ctx) {
                        return BlocProvider.value(
                          value: context.read<LanguageBloc>(),
                          child: FuelTypesSheet(
                            selectedPetrol: petrol,
                            selectedOtherFuelTypes: otherFuelTypes,
                            onFuelTypesChanged: (List<String> selectedPetrol, List<String> selectedOtherFuelTypes) {
                              context.read<FilterBloc>().add(
                                    SetFuelTypesEvent(
                                      petrolTypes: selectedPetrol,
                                      otherFuelTypes: selectedOtherFuelTypes,
                                    ),
                                  );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Expanded(
                child: BlocBuilder<MapBloc, MapState>(
                  buildWhen: (o, n) {
                    return o.selectedWorkingModes != n.selectedWorkingModes;
                  },
                  builder: (context, state) {
                    final selectedWorkingModes = state.selectedWorkingModes;
                    final isAll = selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key) &&
                        selectedWorkingModes.contains(WorkingModeEnum.open.key);
                    final is24_7 = selectedWorkingModes.contains(WorkingModeEnum.open_24_7.key);
                    final isOpen = selectedWorkingModes.contains(WorkingModeEnum.open.key);
                    return QuickFilterWidget(
                      package: AppConstants.packageImage,
                      title: isAll || selectedWorkingModes.isEmpty
                          ? context.localize(NavigatorLocaleKeys.all)
                          : is24_7
                              ? context.localize(NavigatorLocaleKeys.open_24)
                              : context.localize(NavigatorLocaleKeys.open),
                      icon: AppConstants.icons.clock,
                      colorFilter: ColorFilter.mode(AppColors.black, BlendMode.srcIn),
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          useRootNavigator: true,
                          backgroundColor: Colors.transparent,
                          builder: (ctx) {
                            return BlocProvider.value(
                              value: context.read<LanguageBloc>(),
                              child: WorkingModeSheet(
                                selectedWorkingModes: selectedWorkingModes,
                                onWorkingModeChanged: (List<String> modes) {
                                  context.read<MapBloc>().add(
                                        LocationsFilteredByWorkingModes(
                                          workingModes: modes,
                                        ),
                                      );
                                },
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
                child: BlocListener<LanguageBloc, LanguageState>(
                  listenWhen: (o, n) {
                    final changed = o.changeLanguageStatus != n.changeLanguageStatus;
                    final isNewSuccess = n.changeLanguageStatus.isSuccess;
                    return changed && isNewSuccess;
                  },
                  listener: (context, state) {
                    context.read<FacilitiesBloc>().add(GetFacilitiesEvent());
                  },
                  child: BlocBuilder<MapBloc, MapState>(
                    buildWhen: (o, n) {
                      return o.selectedFacilities.length != n.selectedFacilities.length;
                    },
                    builder: (context, state) {
                      final areFacilitiesActive = state.selectedFacilities.isNotEmpty;
                      return QuickFilterWidget(
                        package: AppConstants.packageImage,
                        title: context.localize(NavigatorLocaleKeys.facilities),
                        icon: areFacilitiesActive ? AppConstants.icons.wcActive : AppConstants.icons.wc,
                        onTap: () {
                          final selectedFacilities = context.read<MapBloc>().state.selectedFacilities;
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            useRootNavigator: true,
                            backgroundColor: Colors.transparent,
                            builder: (ctx) {
                              return MultiBlocProvider(
                                providers: [
                                  BlocProvider.value(value: context.read<FacilitiesBloc>()),
                                  BlocProvider.value(value: context.read<LanguageBloc>())
                                ],
                                child: FacilitiesListSheet(
                                  selectedFacilityTypes: selectedFacilities,
                                  onFacilityTypesChanged: (facilities) {
                                    context.read<MapBloc>().add(LocationsFilteredByFacilities(facilities: facilities));
                                  },
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
