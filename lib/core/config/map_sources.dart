import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';

class MapSources {
  const MapSources._();
  static const unClusteredLayer = {
    "id": "unclustered-point",
    "type": "symbol",
    "source": "earthquakes",
    "filter": [
      "!",
      ["has", "point_count"]
    ],
    "layout": {
      "icon-image": ["get", "icon"],
      "icon-size": 0.3,
      "icon-allow-overlap": true,
      "icon-ignore-placement": true,
    },
    "paint": {
      "icon-opacity": 1.0,
      "icon-anchor": ["get", "anchor"],
    },
    "minzoom": 0,
    "maxzoom": 22,
  };
  static Map<String, dynamic> clusterSource(List<LocationEntity> locations) {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 23.0,
      "clusterRadius": 20.0,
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
      late final double lat;
      late final double long;
      late final int id;
      if (location.type.isChargeLocation) {
        lat = double.tryParse(location.chargeLocation.latitude) ?? 0;
        long = double.tryParse(location.chargeLocation.longitude) ?? 0;
        id = location.chargeLocation.id;
      } else {
        print('location.fuelLocation.latitude ${location.fuelLocation.latitude}');
        print('location.fuelLocation.longitude ${location.fuelLocation.longitude}');

        lat = location.fuelLocation.latitude;
        long = location.fuelLocation.longitude;
        id = location.fuelLocation.id;
      }
      final newFeature = {
        "type": "Feature",
        "properties": {
          "id": location.id,
          "location_id": id,
          "mag": 2.3,
          "felt": null,
          "tsunami": 0,
          "icon": "unclustered-point-${location.id}",
          "anchor": "center",
          "type": location.type.name,
        },
        "geometry": {
          "type": "Point",
          "coordinates": [long, lat, 0.0]
        }
      };
      print('added new feature to cluster source: unclustered-point-${location.id}');
      features.add(newFeature);
    }
    (clusterSource['data'] as Map<String, dynamic>).putIfAbsent('features', () => features);
    return clusterSource;
  }

  static const clusterLayer = {
    "id": "clusters",
    "type": "symbol",
    "source": "earthquakes",
    "filter": ["has", "point_count"],
    "layout": {
      "icon-image": "cluster-icon", // Use the custom cluster image
      "icon-size": [
        "step",
        ["get", "point_count"],
        0.22, // Default size for small clusters
        9,
        0.3, // Default size for small clusters
        99, // If point_count is greater than 10
        0.4, // Icon size for medium clusters
        1000, // If point_count is greater than 50
        0.4 // Icon size for large clusters
      ],
      "icon-allow-overlap": true, // Allow overlapping icons if needed
      "icon-ignore-placement": true, // Ignore placement rules to prevent hiding
    },
    "paint": {
      "icon-opacity": 1.0 // Ensure icons are fully visible
    }
  };
  static const clusterCountLayer = {
    "id": "cluster-count",
    "type": "symbol",
    "source": "earthquakes",
    "filter": ["has", "point_count"],
    "layout": {
      "text-field": "{point_count_abbreviated}",
      "text-font": ["Inter Bold", "Arial Unicode MS Bold"],
      "text-size": 14,
      "text-anchor": "center",
      "text-allow-overlap": true,
      "text-ignore-placement": true
    },
    "minzoom": 0,
    "maxzoom": 22,
  };
  static const userLocationLayer = {
    "id": "user-location-layer",
    "type": "symbol",
    "source": "user-location", // Reference the user location source
    "layout": {
      "icon-image": "user-location",
      "icon-size": 0.3,
      "icon-anchor": "center",
      "icon-allow-overlap": true,
      "icon-ignore-placement": true, // Ignore placement to always display the user icon
    },
    "minzoom": 8,
    "maxzoom": 22,
  };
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
              "icon": "user-location",
            }
          }
        ]
      }
    };
  }
}
