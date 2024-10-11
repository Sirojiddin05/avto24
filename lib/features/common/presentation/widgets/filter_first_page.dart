import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_constants.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/enums/other_fuel_types.dart';
import 'package:i_watt_app/core/util/enums/pop_up_status.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/charge_location_single/presentation/widgets/is_integrated_switch_card.dart';
import 'package:i_watt_app/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:i_watt_app/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/connector_types_list.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_category_title.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_count_badge.dart';
import 'package:i_watt_app/features/common/presentation/widgets/fuel_type_item.dart';
import 'package:i_watt_app/features/common/presentation/widgets/selected_vendor_container.dart';
import 'package:i_watt_app/features/common/presentation/widgets/station_status_switches.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FilterFirstPage extends StatefulWidget {
  final ScrollController controller;

  const FilterFirstPage({super.key, required this.controller});

  @override
  State<FilterFirstPage> createState() => _FilterFirstPageState();
}

class _FilterFirstPageState extends State<FilterFirstPage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.controller,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 4, 6),
            child: FilterCategoryTitle(title: LocaleKeys.fuel_types.tr()),
          ),
          FuelTypeItem(
            onTap: () {
              context.read<FilterBloc>().add(const SetSecondPageType(page: 0));
            },
            icon: AppIcons.electricStation,
            title: LocaleKeys.electric_stations.tr(),
            rippleBaseColor: AppColors.limeGreen1,
            badge: BlocBuilder<FilterBloc, FilterState>(
              buildWhen: (o, n) {
                final oldStateCount = o.powerTypes.length + o.connectorTypes.length;
                final newStateCount = n.powerTypes.length + n.connectorTypes.length;
                return oldStateCount != newStateCount;
              },
              builder: (context, state) {
                final count = state.powerTypes.length + state.connectorTypes.length;

                return AnimatedSwitcher(
                  duration: AppConstants.animationDuration,
                  transitionBuilder: (child, anim) {
                    return ScaleTransition(
                      scale: anim,
                      child: child,
                    );
                  },
                  child: count > 0 ? FilterCountBadge(count: count, color: AppColors.limeGreen) : const SizedBox(),
                );
              },
            ),
          ),
          Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: 68),
          FuelTypeItem(
            onTap: () {
              context.read<FilterBloc>().add(const SetSecondPageType(page: 1));
            },
            icon: AppIcons.selectedGasoline,
            title: LocaleKeys.gasoline.tr(),
            rippleBaseColor: AppColors.dodgerBlue,
            badge: BlocBuilder<FilterBloc, FilterState>(
              buildWhen: (o, n) {
                final oldStateCount = o.selectedGasolineTypes.length;
                final newStateCount = n.selectedGasolineTypes.length;
                return oldStateCount != newStateCount;
              },
              builder: (context, state) {
                final count = state.selectedGasolineTypes.length;
                return AnimatedSwitcher(
                  duration: AppConstants.animationDuration,
                  transitionBuilder: (child, anim) {
                    return ScaleTransition(
                      scale: anim,
                      child: child,
                    );
                  },
                  child: count > 0 ? FilterCountBadge(count: count) : const SizedBox(),
                );
              },
            ),
          ),
          Divider(color: context.theme.dividerColor, thickness: 1, height: 1, indent: 68),
          BlocBuilder<FilterBloc, FilterState>(
            buildWhen: (previous, current) => previous.selectedOtherFuelTypes != current.selectedOtherFuelTypes,
            builder: (ctx, state) {
              return Column(
                children: List.generate(
                  OtherFuelTypes.values.length,
                  (index) {
                    final fuelType = OtherFuelTypes.values[index];
                    final isSelected = state.selectedOtherFuelTypes.contains(fuelType.key);
                    return WSwitchTile(
                      title: fuelType.title.tr(),
                      isSelectedDefault: isSelected,
                      hasDivider: index != OtherFuelTypes.values.length - 1,
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      includeIcon: true,
                      icon: AnimatedCrossFade(
                        crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                        firstChild: SvgPicture.asset(fuelType.selectedIcon, width: 40, height: 40),
                        secondChild: SvgPicture.asset(fuelType.unselectedIcon, width: 40, height: 40),
                        duration: const Duration(milliseconds: 300),
                      ),
                      switchColor: fuelType.selectedColor,
                      onSwitch: (val) {
                        context.read<FilterBloc>().add(
                              SelectUnSelectOtherFuelTypeEvent(
                                otherFuelKey: fuelType.key,
                              ),
                            );
                      },
                    );
                  },
                ),
              );
            },
          ),
          BlocBuilder<FilterBloc, FilterState>(
            buildWhen: (previous, current) => previous.statuses != current.statuses,
            builder: (ctx, state) {
              final filterKeys = state.statuses;
              return StationStatusSwitches(
                defaultSelectedStatuses: filterKeys,
                onChanged: (List<String> value) {
                  context.read<FilterBloc>().add(SelectStatusesEvent(statuses: value));
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
