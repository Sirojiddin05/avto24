// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:formz/formz.dart';
// import 'package:i_watt_app/core/util/extensions/build_context_extension.dart';
// import 'package:i_watt_app/features/common/presentation/blocs/user_location_bloc/location_service_bloc.dart';
// import 'package:i_watt_app/features/map/presentation/blocs/map_bloc/map_bloc.dart';
// import 'package:i_watt_app/features/map/presentation/widgets/location_button.dart';
// import 'package:i_watt_app/features/map/presentation/widgets/map_info_button.dart';
// import 'package:i_watt_app/features/map/presentation/widgets/zoom_buttons.dart';

// class MapControllers extends StatelessWidget {
//   final AnimationController sizeController;

//   const MapControllers({super.key, required this.sizeController});

//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       right: 0,
//       bottom: context.sizeOf.height * .4,
//       child: SizeTransition(
//         axis: Axis.horizontal,
//         axisAlignment: -1,
//         sizeFactor: sizeController,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             const MapInfoButton(),
//             const MapZoomButtons(),
//             // BlocListener<MapBloc, MapState>(
//             //   listenWhen: (o, n) => o.isMapInitialized != n.isMapInitialized,
//             //   listener: (BuildContext context, MapState state) {
//             //     if (state.isMapInitialized) {
//             //       context.read<UserLocationBloc>().add(const SetMyPositionEvent());
//             //     }
//             //   },
//             //   child: BlocBuilder<UserLocationBloc, UserLocationState>(
//             //     buildWhen: (o, n) {
//             //       final isLocationAccessStatusChanged = o.locationAccessStatus != n.locationAccessStatus;
//             //       final isUserLocationAccessingStatusChanged = o.userLocationAccessingStatus != n.userLocationAccessingStatus;
//             //       return isLocationAccessStatusChanged || isUserLocationAccessingStatusChanged;
//             //     },
//             //     builder: (context, state) {
//             //       return LocateMeButton(
//             //         onTap: () => _currentLocationTap(context, state),
//             //         isLoading: state.userLocationAccessingStatus.isInProgress,
//             //       );
//             //     },
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _currentLocationTap(BuildContext context, UserLocationState state) {
//     if (!state.locationAccessStatus.isPermissionGranted) {
//       context.read<UserLocationBloc>().add(const RequestLocationAccess());
//     } else {
//       context.read<UserLocationBloc>().add(const SetMyPositionEvent());
//     }
//   }
// }
