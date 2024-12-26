import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/util/extensions/build_context_extension.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';

class MapLocationsLoadingIndicator extends StatelessWidget {
  const MapLocationsLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      right: 0,
      left: 0,
      bottom: context.padding.bottom,
      child: BlocBuilder<MapBloc, MapState>(
        builder: (context, state) {
          final isFetchingFromRemote = state.getLocationsFromRemoteStatus.isInProgress;
          final isFetchingFromLocal = state.getChargeLocationsStatus.isInProgress;
          final drawingObjects = isFetchingFromRemote || isFetchingFromLocal;
          if (drawingObjects) {
            return LinearProgressIndicator(
              valueColor: const AlwaysStoppedAnimation(AppColors.dodgerBlue),
              color: context.bottomNavigationBarTheme.backgroundColor,
              minHeight: 3,
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
