import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/avto_24_navigator_package.dart';
import 'package:avto_24_navigator_package/core/config/locale_keys.dart';
import 'package:avto_24_navigator_package/core/util/enums/other_fuel_types.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/connector_types_list.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_category_title.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FilterSecondPage extends StatefulWidget {
  final ScrollController controller;

  const FilterSecondPage({super.key, required this.controller});

  @override
  State<FilterSecondPage> createState() => _FilterSecondPageState();
}

class _FilterSecondPageState extends State<FilterSecondPage> with SingleTickerProviderStateMixin {
  late final AnimationController sizeController;
  final chargers = OtherFuelTypes.chargingStations;

  @override
  void initState() {
    super.initState();
    final isSwitched = context.read<FilterBloc>().state.temporaryOtherFuelTypes.contains(chargers.key);
    sizeController =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 250), value: isSwitched ? 1 : 0);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      controller: widget.controller,
      padding: EdgeInsets.only(bottom: context.padding.bottom + 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          BlocConsumer<FilterBloc, FilterState>(
            listener: (ctx, state) {
              if (state.temporaryOtherFuelTypes.contains(chargers.key)) {
                sizeController.forward();
              } else {
                sizeController.reverse();
              }
            },
            buildWhen: (o, n) {
              final chargersKey = chargers.key;
              final oldStateContainsChargers = o.temporaryOtherFuelTypes.contains(chargersKey);
              final newStateContainsChargers = n.temporaryOtherFuelTypes.contains(chargersKey);
              return oldStateContainsChargers != newStateContainsChargers;
            },
            builder: (ctx, state) {
              final isSelected = state.temporaryOtherFuelTypes.contains(chargers.key);
              return WSwitchTile(
                title: context.localize(NavigatorLocaleKeys.see_charging_stations),
                isSelectedDefault: isSelected,
                hasDivider: false,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                includeIcon: true,
                icon: AnimatedCrossFade(
                  crossFadeState: isSelected ? CrossFadeState.showFirst : CrossFadeState.showSecond,
                  firstChild: SvgPicture.asset(
                    chargers.selectedIcon(),
                    width: 40,
                    height: 40,
                    package: AppConstants.packageImage,
                  ),
                  secondChild: SvgPicture.asset(
                    chargers.unselectedIcon(),
                    width: 40,
                    height: 40,
                    package: AppConstants.packageImage,
                  ),
                  duration: const Duration(milliseconds: 300),
                ),
                switchColor: chargers.selectedColor,
                onSwitch: (val) {
                  context.read<FilterBloc>().add(
                        SelectTemporaryOtherFuelTypeEvent(
                          otherFuelKey: chargers.key,
                        ),
                      );
                },
              );
            },
          ),
          SizeTransition(
            axis: Axis.horizontal,
            sizeFactor: sizeController,
            axisAlignment: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<FilterBloc, FilterState>(
                  buildWhen: (previous, current) => previous.temporaryConnectorTypes != current.temporaryConnectorTypes,
                  builder: (ctx, state) {
                    final connectorTypes = state.temporaryConnectorTypes;
                    return ConnectorTypesList(
                      defaultSelectedTypes: connectorTypes,
                      onChanged: (List<int> value) {
                        context.read<FilterBloc>().add(SelectTemporaryConnectorTypeEvent(connectorTypes: value));
                      },
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 0, 6),
                  child: FilterCategoryTitle(title: context.localize(NavigatorLocaleKeys.power)),
                ),
                BlocBuilder<PowerTypesBloc, PowerTypesState>(
                  builder: (ctx, state) {
                    return BlocBuilder<FilterBloc, FilterState>(
                      buildWhen: (previous, current) => previous.temporaryPowerTypes != current.temporaryPowerTypes,
                      builder: (context, filterState) {
                        final powerTypes = filterState.temporaryPowerTypes;
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: List.generate(
                            state.powerTypes.length,
                            (index) {
                              final power = state.powerTypes[index];
                              return WSwitchTile(
                                icon: null,
                                hasDivider: index != state.powerTypes.length - 1,
                                title: '${power.maxElectricPower} ${context.localize(NavigatorLocaleKeys.kW)}',
                                includeIcon: false,
                                isSelectedDefault: powerTypes.contains(power.maxElectricPower),
                                onSwitch: (val) {
                                  context.read<FilterBloc>().add(
                                        SelectTemporaryPowerTypeEvent(
                                          powerType: power.maxElectricPower,
                                        ),
                                      );
                                },
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
