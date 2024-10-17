import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/facilities_model.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/map_station_detail_model.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/work_times_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/facilities_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/work_times_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class MapStationDetailEntity extends Equatable {
  const MapStationDetailEntity(
      {this.id = -1,
      this.name = '',
      this.legalName = '',
      this.address = '',
      this.isOpenNow = false,
      this.isOpen_24_7 = false,
      this.longitude = '',
      this.latitude = '',
      this.phone = '',
      this.email = '',
      this.website = '',
      this.logo = '',
      this.sharhId = '',
      this.commonStationId = -1,
      this.isFavorite = false,
      this.instagram = '',
      this.telegram = '',
      this.youtube = '',
      this.distance = -1,
      this.galleries = const [],
      this.workTimes = const [],
      this.rating = '',
      this.facilities = const [],
      this.workType = 1,
      this.reviewCount = -1,
      this.fuels = const []});

  final int id;
  final String name;
  final String legalName;
  final String address;
  final bool isOpenNow;
  final bool isOpen_24_7;
  final String longitude;
  final String latitude;
  final String phone;
  final String email;
  final String website;
  final String logo;
  final String sharhId;
  final int commonStationId;
  final bool isFavorite;
  final double distance;
  final String telegram;
  final String instagram;
  final String youtube;
  final List<String> galleries;
  @FuelsConverter()
  final List<FuelsEntity> fuels;
  @WorkTimesConverter()
  final List<WorkTimesEntity> workTimes;
  @FacilitiesConverter()
  final List<FacilitiesEntity> facilities;
  final int reviewCount;
  final String rating;
  final int workType;
  @override
  List<Object?> get props => [
        id,
        name,
        legalName,
        latitude,
        longitude,
        address,
        isOpenNow,
        isOpen_24_7,
        phone,
        email,
        website,
        logo,
        sharhId,
        commonStationId,
        isFavorite,
        distance,
        youtube,
        telegram,
        instagram,
        fuels,
        galleries,
        workTimes,
        reviewCount,
        facilities,
        rating,
        workType
      ];
}
