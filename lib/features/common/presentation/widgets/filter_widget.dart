import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_Icon_card.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_sheet.dart';
import 'package:i_watt_app/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';

class FilterWidget extends StatelessWidget {
  const FilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilterBloc, FilterState>(
      buildWhen: (o, n) {
        final isConnectorTypesChanged = o.connectorTypes != n.connectorTypes;
        final isPowerTypesChanged = o.powerTypes != n.powerTypes;
        final isStatusesChanged = o.statuses != n.statuses;
        final isPetrolTypesChanged = o.petrolTypes != n.petrolTypes;
        final isOtherFuelTypesChanged = o.otherFuelTypes != n.otherFuelTypes;
        return isConnectorTypesChanged || isPowerTypesChanged || isStatusesChanged || isPetrolTypesChanged || isOtherFuelTypesChanged;
      },
      builder: (context, state) {
        final isActive = state.powerTypes.isNotEmpty ||
            state.connectorTypes.isNotEmpty ||
            state.statuses.isNotEmpty ||
            state.petrolTypes.isNotEmpty ||
            state.otherFuelTypes.isNotEmpty;
        return FilterIconCard(
          isActive: isActive,
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Colors.transparent,
              useRootNavigator: true,
              isScrollControlled: true,
              constraints: BoxConstraints(maxHeight: context.sizeOf.height - kToolbarHeight),
              builder: (ctx) {
                return const FilterSheet();
              },
            );
          },
        );
      },
    );
  }
}
