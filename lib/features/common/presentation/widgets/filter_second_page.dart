import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:i_watt_app/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/connector_types_list.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_category_title.dart';
import 'package:i_watt_app/features/common/presentation/widgets/w_switch_tile.dart';
import 'package:i_watt_app/generated/locale_keys.g.dart';

class FilterSecondPage extends StatefulWidget {
  final ScrollController controller;

  const FilterSecondPage({super.key, required this.controller});

  @override
  State<FilterSecondPage> createState() => _FilterSecondPageState();
}

class _FilterSecondPageState extends State<FilterSecondPage> with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SingleChildScrollView(
      controller: widget.controller,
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
            child: FilterCategoryTitle(title: LocaleKeys.power.tr()),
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
                          title: '${power.maxElectricPower} ${LocaleKeys.kW.tr()}',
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
    );
  }

  @override
  bool get wantKeepAlive => true;
}
