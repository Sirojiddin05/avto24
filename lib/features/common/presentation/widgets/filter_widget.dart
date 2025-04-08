import 'package:avto_24_navigator_package/features/common/presentation/blocs/connector_types_bloc/connector_types_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/location_statuses_bloc/location_statuses_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/power_types_bloc/power_types_bloc.dart';
import 'package:avto_24_navigator_package/features/profile/presentation/blocs/change_language_bloc/change_language_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/filter_bloc/filter_bloc.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_Icon_card.dart';
import 'package:avto_24_navigator_package/features/common/presentation/widgets/filter_sheet.dart';
import 'package:avto_24_navigator_package/features/list/presentation/blocs/charge_locations_bloc/charge_locations_bloc.dart';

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
        return isConnectorTypesChanged ||
            isPowerTypesChanged ||
            isStatusesChanged ||
            isPetrolTypesChanged ||
            isOtherFuelTypesChanged;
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
                return MultiBlocProvider(
                  providers: [
                    BlocProvider.value(value: context.read<FilterBloc>()),
                    BlocProvider.value(value: context.read<LocationStatusesBloc>()),
                    BlocProvider.value(value: context.read<PowerTypesBloc>()),
                    BlocProvider.value(value: context.read<ConnectorTypesBloc>()),
                    BlocProvider.value(value: context.read<LanguageBloc>())
                  ],
                  child: const FilterSheet(),
                );
              },
            );
          },
        );
      },
    );
  }
}
