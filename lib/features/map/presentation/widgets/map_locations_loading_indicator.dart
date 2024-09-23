import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
import 'package:i_watt_app/features/map/presentation/blocs/map_locations_bloc/map_locations_bloc.dart';

class MapLocationsLoadingIndicator extends StatelessWidget {
  const MapLocationsLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      left: 0,
      bottom: context.padding.bottom,
      child: BlocBuilder<MapLocationsBloc, MapLocationsState>(
        builder: (context, state) {
          final isFetchingFromRemote = state.getLocationsFromRemoteStatus.isInProgress;
          final isFetchingFromLocal = state.getChargeLocationsStatus.isInProgress;
          final drawingObjects = isFetchingFromRemote || isFetchingFromLocal;
          if (drawingObjects) {
            return LinearProgressIndicator(
              valueColor: const AlwaysStoppedAnimation(AppColors.dodgerBlue),
              color: context.bottomNavigationBarTheme.backgroundColor,
              minHeight: 4,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
