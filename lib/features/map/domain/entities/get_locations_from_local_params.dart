import 'package:maplibre_gl/maplibre_gl.dart';

class GetChargeLocationsFromLocalSourceParams {
  const GetChargeLocationsFromLocalSourceParams({
    this.locationIds = const [],
    this.visibleRegion,
  });

  final List<int> locationIds;
  final LatLngBounds? visibleRegion;

  ({String conditions, List<dynamic> args}) generateQuery() {
    final List<String> conditions = [];
    final List<dynamic> args = [];

    if (locationIds.isNotEmpty) {
      conditions.add('id IN (${locationIds.map((_) => '?').join(', ')})');
      args.addAll(locationIds);
    }
    if (visibleRegion != null) {
      conditions.add('(latitude BETWEEN ? AND ? AND longitude BETWEEN ? AND ?)');
      args.add(visibleRegion!.southwest.latitude);
      args.add(visibleRegion!.northeast.latitude);
      args.add(visibleRegion!.southwest.longitude);
      args.add(visibleRegion!.northeast.longitude);
    }

    conditions.add('is_active = ?');
    args.add(1);

    final whereClause = conditions.isNotEmpty ? 'WHERE ${conditions.join(' AND ')}' : '';
    return (conditions: whereClause, args: args);
  }
}
