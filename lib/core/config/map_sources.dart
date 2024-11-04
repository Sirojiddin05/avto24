import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:i_watt_app/core/config/app_colors.dart';
import 'package:i_watt_app/core/config/app_icons.dart';
import 'package:i_watt_app/core/util/my_functions.dart';
import 'package:i_watt_app/features/map/domain/entities/location_entity.dart';
import 'package:i_watt_app/features/map/presentation/widgets/fuel_location_pin_widget.dart';
import 'package:i_watt_app/features/splash/presentation/splash_sreen.dart';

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

  static Uint8List? petrolActiveLocation;
  static Uint8List? petrolInActiveLocation;
  static Uint8List? methaneActiveLocation;
  static Uint8List? methaneInActiveLocation;
  static Uint8List? propaneActiveLocation;
  static Uint8List? propaneInActiveLocation;
  static Uint8List? dieselActiveLocation;
  static Uint8List? dieselInActiveLocation;
  static Uint8List? chargerActiveLocation;
  static Uint8List? chargerInActiveLocation;

  static Future<void> setLocationImages() async {
    final splashItems = <SplashItem>[
      SplashItem(color: AppColors.dodgerBlue, icon: AppIcons.petrolLocation),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.petrolLocation),
      SplashItem(color: AppColors.limeGreen, icon: AppIcons.gasLocation),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.gasLocation),
      SplashItem(color: AppColors.internationOrange, icon: AppIcons.gasLocation),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.gasLocation),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.dieselLocation),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.gasLocation),
      SplashItem(color: AppColors.deepSkyBlue, icon: AppIcons.union),
      SplashItem(color: AppColors.solitude1, icon: AppIcons.union),
    ];
    petrolActiveLocation = await MyFunctions.createImageFromWidget(
      Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: splashItems[0].color,
          border: Border.all(width: 5.64, color: AppColors.white),
        ),
        child: SvgPicture.asset(splashItems[0].icon),
      ),
    );
    petrolInActiveLocation = await MyFunctions.createImageFromWidget(
      Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: splashItems[1].color,
          border: Border.all(width: 5.64, color: AppColors.white),
        ),
        child: SvgPicture.asset(splashItems[1].icon),
      ),
    );
    methaneActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[2].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[2].icon),
    ));
    methaneInActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[3].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[3].icon),
    ));
    propaneActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[4].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[4].icon),
    ));
    propaneInActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[5].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[5].icon),
    ));
    dieselActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[6].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[6].icon),
    ));
    dieselInActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[7].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[7].icon),
    ));
    chargerActiveLocation = await MyFunctions.createImageFromWidget(Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: splashItems[8].color,
        border: Border.all(width: 5.64, color: AppColors.white),
      ),
      child: SvgPicture.asset(splashItems[8].icon),
    ));
    chargerInActiveLocation = await MyFunctions.createImageFromWidget(
      Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: splashItems[9].color,
          border: Border.all(width: 5.64, color: AppColors.white),
        ),
        child: SvgPicture.asset(splashItems[9].icon),
      ),
    );
  }

  static Uint8List getPointAppearance(String type, bool isActive) {
    if (type == 'petrol') {
      if (isActive) {
        return petrolActiveLocation!;
      }
      return propaneInActiveLocation!;
    }
    if (type == 'methane') {
      if (isActive) {
        return methaneActiveLocation!;
      }
      return methaneInActiveLocation!;
    }
    if (type == 'propane') {
      if (isActive) {
        return propaneActiveLocation!;
      }
      return propaneInActiveLocation!;
    }
    if (type == 'diesel') {
      if (isActive) {
        return dieselActiveLocation!;
      }
      return dieselInActiveLocation!;
    }
    if (type == 'charger') {
      if (isActive) {
        return chargerActiveLocation!;
      }
      return chargerInActiveLocation!;
    }
    return petrolActiveLocation!;
  }
}
