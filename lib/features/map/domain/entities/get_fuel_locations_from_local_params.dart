class GetFuelLocationsFromLocalParams {
  const GetFuelLocationsFromLocalParams({
    this.locationIds = const [],
  });

  final List<int> locationIds;

  ({String conditions, List<dynamic> args}) generateQuery() {
    final List<String> conditions = [];
    final List<dynamic> args = [];

    if (locationIds.isNotEmpty) {
      conditions.add('id IN (${locationIds.map((_) => '?').join(', ')})');
      args.addAll(locationIds);
    }

    final whereClause = conditions.isNotEmpty ? 'WHERE ${conditions.join(' AND ')}' : '';
    return (conditions: whereClause, args: args);
  }
}
