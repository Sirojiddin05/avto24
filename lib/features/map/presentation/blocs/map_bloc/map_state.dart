// part of 'map_bloc.dart';
//
// class MapState extends Equatable {
//   const MapState({
//     this.userCurrentLat = 0,
//     this.userCurrentLong = 0,
//     this.hasLuminosity = false,
//     this.isMapInitialized = false,
//     this.locationSingleOpened = false,
//   });
//
//   final double userCurrentLat;
//   final double userCurrentLong;
//   final bool hasLuminosity;
//   final bool isMapInitialized;
//   final bool locationSingleOpened;
//
//   MapState copyWith({
//     bool? hasLuminosity,
//     bool? isMapInitialized,
//     bool? locationSingleOpened,
//     double? userCurrentLat,
//     double? userCurrentLong,
//   }) {
//     return MapState(
//       userCurrentLat: userCurrentLat ?? this.userCurrentLat,
//       userCurrentLong: userCurrentLong ?? this.userCurrentLong,
//       hasLuminosity: hasLuminosity ?? this.hasLuminosity,
//       isMapInitialized: isMapInitialized ?? this.isMapInitialized,
//       locationSingleOpened: locationSingleOpened ?? this.locationSingleOpened,
//     );
//   }
//
//   @override
//   List<Object?> get props => [
//         userCurrentLat,
//         userCurrentLong,
//         hasLuminosity,
//         isMapInitialized,
//         locationSingleOpened,
//       ];
// }
