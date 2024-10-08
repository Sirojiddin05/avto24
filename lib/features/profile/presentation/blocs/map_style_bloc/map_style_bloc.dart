// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// import 'package:i_watt_app/core/config/storage_keys.dart';
// import 'package:i_watt_app/core/services/storage_repository.dart';
// import 'package:i_watt_app/core/util/enums/map_styles_enum.dart';
// import 'package:meta/meta.dart';
//
// part 'map_style_event.dart';
// part 'map_style_state.dart';
//
// class MapStyleBloc extends Bloc<MapStyleEvent, MapStyleState> {
//   MapStyleBloc()
//       : super(
//           MapStyleState(
//             mapStyle: MapStylesEnum.values.firstWhere(
//               (element) {
//                 return element.name ==
//                     StorageRepository.getString(
//                       StorageKeys.currentMapStyle,
//                       defValue: MapStylesEnum.streets.name,
//                     );
//               },
//             ),
//           ),
//         ) {
//     on<SetMapStylesEvent>((event, emit) async {
//       await StorageRepository.putString(StorageKeys.currentMapStyle, event.mapStyle.name);
//       emit(MapStyleState(mapStyle: event.mapStyle));
//     });
//   }
// }
