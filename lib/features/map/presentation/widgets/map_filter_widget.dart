import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_Icon_card.dart';
import 'package:i_watt_app/features/common/presentation/widgets/filter_sheet.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_locations_bloc/map_locations_bloc.dart';

class MapFilterWidget extends StatelessWidget {
  const MapFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapLocationsBloc, MapLocationsState>(
      buildWhen: (o, n) {
        final isConnectorTypesChanged = o.selectedConnectorTypes != n.selectedConnectorTypes;
        final isPowerTypesChanged = o.selectedPowerTypes != n.selectedPowerTypes;
        final isStatusesChanged = o.selectedStatuses != n.selectedStatuses;
        final isPetrolTypesChanged = o.selectedPetrolTypes != n.selectedPetrolTypes;
        final isOtherFuelTypesChanged = o.selectedOtherFuelTypes != n.selectedOtherFuelTypes;
        return isConnectorTypesChanged || isPowerTypesChanged || isStatusesChanged || isPetrolTypesChanged || isOtherFuelTypesChanged;
      },
      builder: (context, state) {
        final isActive = state.selectedPowerTypes.isNotEmpty ||
            state.selectedConnectorTypes.isNotEmpty ||
            state.selectedStatuses.isNotEmpty ||
            state.selectedPetrolTypes.isNotEmpty ||
            state.selectedOtherFuelTypes.isNotEmpty;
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
                return FilterSheet(
                  onChanged: ({
                    required List<int> powerTypes,
                    required List<int> connectorType,
                    required List<String> locationStatuses,
                    required List<String> petrolTypes,
                    required List<String> otherFuelTypes,
                  }) {
                    context.read<MapLocationsBloc>().add(
                          LocationsFiltered(
                            powerTypes: powerTypes,
                            connectorTypes: connectorType,
                            locationStatuses: locationStatuses,
                            petrolTypes: petrolTypes,
                            otherFuelTypes: otherFuelTypes,
                          ),
                        );
                    Navigator.pop(ctx);
                  },
                  selectedPowerTypes: state.selectedPowerTypes,
                  selectedConnectorTypes: state.selectedConnectorTypes,
                  locationStatuses: state.selectedStatuses,
                  petrolTypes: state.selectedPetrolTypes,
                  otherFuelTypes: state.selectedOtherFuelTypes,
                );
              },
            );
          },
        );
      },
    );
  }
}
