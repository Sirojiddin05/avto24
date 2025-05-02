import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/facilities_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/fuels_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/work_times_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/data/models/your_reports_model.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/facilities_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/fuels_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/work_times_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/your_reports_entity.dart';

class FuelLocationSingleEntity {
  const FuelLocationSingleEntity({
    this.id = -1,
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
    this.spotsCount = -1,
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
    this.fuels = const [],
    this.lastOpenAt = '',
    this.lastOpenInfoSource = '',
    this.warningAboutZapravkaInfo = false,
    this.openStatusVotes = -1,
    this.closedStatusVotes = -1,
    this.totalOpenStatusVotesCount = -1,
    this.nextOpenStatusVoteAt = '',
    this.yourReports = const [],
    this.buyAvailable = false,
  });

  final int id;
  final String name;
  final String legalName;
  final int spotsCount;
  final String address;
  final bool isOpenNow;
  final bool isOpen_24_7;
  final String longitude;
  final String latitude;
  final String phone;
  final String email;
  final String website;
  final String logo;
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
  final String sharhId;
  final int reviewCount;
  final String rating;
  final int workType;
  final String lastOpenAt;
  final String lastOpenInfoSource;
  final bool warningAboutZapravkaInfo;
  final double openStatusVotes;
  final double closedStatusVotes;
  final int totalOpenStatusVotesCount;
  final String nextOpenStatusVoteAt;
  @YourReportsConverter()
  final List<YourReportsEntity> yourReports;
  final bool buyAvailable;

  FuelLocationSingleEntity copyWith({
    int? id,
    String? name,
    String? legalName,
    int? spotsCount,
    String? address,
    bool? isOpenNow,
    bool? isOpen_24_7,
    String? longitude,
    String? latitude,
    String? phone,
    String? email,
    String? website,
    String? logo,
    String? sharhId,
    int? commonStationId,
    bool? isFavorite,
    double? distance,
    String? telegram,
    String? instagram,
    String? youtube,
    List<String>? galleries,
    List<FuelsEntity>? fuels,
    List<WorkTimesEntity>? workTimes,
    List<FacilitiesEntity>? facilities,
    int? reviewCount,
    String? rating,
    int? workType,
    String? lastOpenAt,
    String? lastOpenInfoSource,
    bool? warningAboutZapravkaInfo,
    double? openStatusVotes,
    double? closedStatusVotes,
    int? totalOpenStatusVotesCount,
    String? nextOpenStatusVoteAt,
    List<YourReportsEntity>? yourReports,
    bool? buyAvailable,
  }) {
    return FuelLocationSingleEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      legalName: legalName ?? this.legalName,
      spotsCount: spotsCount ?? this.spotsCount,
      address: address ?? this.address,
      isOpenNow: isOpenNow ?? this.isOpenNow,
      isOpen_24_7: isOpen_24_7 ?? this.isOpen_24_7,
      longitude: longitude ?? this.longitude,
      latitude: latitude ?? this.latitude,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      logo: logo ?? this.logo,
      sharhId: sharhId ?? this.sharhId,
      commonStationId: commonStationId ?? this.commonStationId,
      isFavorite: isFavorite ?? this.isFavorite,
      distance: distance ?? this.distance,
      telegram: telegram ?? this.telegram,
      instagram: instagram ?? this.instagram,
      youtube: youtube ?? this.youtube,
      galleries: galleries ?? this.galleries,
      fuels: fuels ?? this.fuels,
      workTimes: workTimes ?? this.workTimes,
      facilities: facilities ?? this.facilities,
      reviewCount: reviewCount ?? this.reviewCount,
      rating: rating ?? this.rating,
      workType: workType ?? this.workType,
      lastOpenAt: lastOpenAt ?? this.lastOpenAt,
      lastOpenInfoSource: lastOpenInfoSource ?? this.lastOpenInfoSource,
      warningAboutZapravkaInfo: warningAboutZapravkaInfo ?? this.warningAboutZapravkaInfo,
      openStatusVotes: openStatusVotes ?? this.openStatusVotes,
      closedStatusVotes: closedStatusVotes ?? this.closedStatusVotes,
      totalOpenStatusVotesCount: totalOpenStatusVotesCount ?? this.totalOpenStatusVotesCount,
      nextOpenStatusVoteAt: nextOpenStatusVoteAt ?? this.nextOpenStatusVoteAt,
      yourReports: yourReports ?? this.yourReports,
      buyAvailable: buyAvailable ?? this.buyAvailable,
    );
  }
}
