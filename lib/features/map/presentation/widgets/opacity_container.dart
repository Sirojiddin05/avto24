import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/features/common/presentation/blocs/user_location_bloc/location_service_bloc.dart';
import 'package:avto_24_navigator_package/features/map/presentation/blocs/map_bloc/map_bloc.dart';

class MapOpacityContainer extends StatelessWidget {
  const MapOpacityContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      right: 0,
      left: 0,
      child: BlocListener<UserLocationBloc, UserLocationState>(
        listenWhen: (o, n) {
          final isLocationAccessStatusChanged = o.locationAccessStatus != n.locationAccessStatus;
          return isLocationAccessStatusChanged;
        },
        listener: (context, state) {
          final locationAccessStatus = state.locationAccessStatus;
          final includeLuminosity =
              locationAccessStatus.isLocationServiceDisabled || locationAccessStatus.isPermissionDenied;
          context.read<MapBloc>().add(ChangeLuminosityStateEvent(hasLuminosity: includeLuminosity));
        },
        child: BlocBuilder<MapBloc, MapState>(
          builder: (context, state) {
            return AnimatedContainer(
              height: state.hasLuminosity ? 188 : 0,
              decoration: BoxDecoration(
                gradient: state.hasLuminosity
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [AppColors.black, Colors.transparent],
                      )
                    : null,
              ),
              duration: const Duration(milliseconds: 400),
            );
          },
        ),
      ),
    );
  }
}
