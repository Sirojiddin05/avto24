import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';

class MapSources {
  const MapSources._();

  static Map<String, dynamic> clusterSource(List<MapLocationEntity> locations) {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 16.0,
      "clusterRadius": 50.0,
    };
    clusterSource.putIfAbsent('data', () {
      return {
        "type": "FeatureCollection",
        "crs": {
          "type": "name",
          "properties": {"name": "urn:ogc:def:crs:OGC:1.3:CRS84"}
        },
      };
    });
    final features = <Map<String, dynamic>>[];
    for (final location in locations) {
      late final int id;
      late final double lat;
      late final double long;
      late final String title;
      late final String address;
      late final double distance;
      if (location.type.isChargeLocation) {
        final charger = location.chargeLocation;
        id = charger.id;
        lat = double.tryParse(charger.latitude) ?? 0;
        long = double.tryParse(charger.longitude) ?? 0;
        title = '${charger.vendor.name} "${charger.locationName}"';
        address = charger.address;
        distance = charger.distance;
      } else {

        final fuelLocation = location.fuelLocation;
        if(fuelLocation.id==3315){
          print('drawing ${3315}');

        }
        id = fuelLocation.id;
        lat = fuelLocation.latitude;
        long = fuelLocation.longitude;
        title = '${fuelLocation.legalName} "${fuelLocation.name}"';
        address = fuelLocation.address;
        distance = fuelLocation.distance;
      }
      final newFeature = {
        "type": "Feature",
        "properties": {
          "mag": 2.3,
          "anchor": "center",
          "felt": null,
          "tsunami": 0,
          "type": location.type.name,
          "id": location.id,
          "icon": "unclustered-point-${location.id}",
          "location-data": {
            "id": id,
            "title": title,
            "address": address,
            "distance": distance,
          }
        },
        "geometry": {
          "type": "Point",
          "coordinates": [long, lat, 0.0]
        }
      };
      features.add(newFeature);
    }
    (clusterSource['data'] as Map<String, dynamic>).putIfAbsent('features', () => features);
    return clusterSource;
  }

  static Map<String, dynamic> userLocationSource(double lat, double long) {
    return {
      "type": "geojson",
      "data": {
        "type": "FeatureCollection",
        "features": [
          {
            "type": "Feature",
            "geometry": {
              "type": "Point",
              "coordinates": [long, lat]
            },
            "properties": {
              "id": "user-location",
              "icon": "user-location",
            }
          }
        ]
      },
      "minzoom": 8.0,
      "maxzoom": 22.0,
    };
  }
}
