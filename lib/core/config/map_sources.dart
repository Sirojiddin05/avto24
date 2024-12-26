import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:avto_24_navigator_package/core/config/app_colors.dart';
import 'package:avto_24_navigator_package/core/config/app_icons.dart';
import 'package:avto_24_navigator_package/core/util/my_functions.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/location_entity.dart';
import 'package:avto_24_navigator_package/features/map/presentation/widgets/fuel_location_pin_widget.dart';
import 'package:avto_24_navigator_package/features/splash/presentation/splash_sreen.dart';

class MapSources {
  MapSources._();

  static Map<String, dynamic> clusterSource(List<MapLocationEntity> locations) {
    final clusterSource = {
      "type": "geojson",
      "cluster": true,
      "clusterMaxZoom": 16.0,
      "clusterRadius": 44.0,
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
      late final String pinKey;
      if (location.type.isChargeLocation) {
        final charger = location.chargeLocation;
        id = charger.id;
        lat = double.tryParse(charger.latitude) ?? 0;
        long = double.tryParse(charger.longitude) ?? 0;
        title = '${charger.vendor.name} "${charger.locationName}"';
        address = charger.address;
        distance = charger.distance;
        pinKey = MyFunctions.getChargerPinKey(charger);
      } else {
        final fuelLocation = location.fuelLocation;
        id = fuelLocation.id;
        lat = fuelLocation.latitude;
        long = fuelLocation.longitude;
        title = '${fuelLocation.legalName} "${fuelLocation.name}"';
        address = fuelLocation.address;
        distance = fuelLocation.distance;
        pinKey = MyFunctions.getFuelPinKey(MyFunctions.getFuelList(fuelLocation.fuels), fuelLocation.isOpenNow);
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
          "icon": pinKey,
          if (pinKey.isNotEmpty) ...{
            "icon": pinKey,
          },
          "location-data": {
            "id": id,
            "title": title,
            "address": address,
            "distance": distance,
          },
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

  static Map<String, dynamic> unClusteredPointLayer() {
    return {
      "icon-image": ["get", "icon"],
      "icon-anchor": ["get", "anchor"],
      "icon-size": 1,
      "visible": true,
      "icon-allow-overlap": true,
      "icon-ignore-placement": true,
    };
  }

  static Map<String, dynamic> clustersLayer() {
    return {
      "icon-image": "cluster-icon", // Use the custom cluster image
      "icon-size": [
        "step",
        ["get", "point_count"],
        0.8,
        10,
        1.2,
        99,
        1.4,
        1000,
        1.4
      ],
      "visible": true,
      "icon-allow-overlap": true,
      "icon-ignore-placement": true,
    };
  }

  static Map<String, dynamic> clusterCountLayer() {
    return {
      "text-field": ["get", "point_count"],
      "text-size": 14,
      "text-anchor": "center",
      "text-allow-overlap": true,
      "text-ignore-placement": true,
      "visible": true,
    };
  }

  static Map<String, dynamic> userLocationLayer() {
    return {
      "icon-image": "user-location",
      "icon-size": 1,
      "icon-anchor": "center",
      "icon-allow-overlap": true,
      "icon-ignore-placement": true,
    };
  }
}
