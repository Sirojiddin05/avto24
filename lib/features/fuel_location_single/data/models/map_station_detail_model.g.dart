// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_station_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MapStationDetailModel _$MapStationDetailModelFromJson(
        Map<String, dynamic> json) =>
    MapStationDetailModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      address: json['address'] as String? ?? '',
      commonStationId: (json['common_station_id'] as num?)?.toInt() ?? -1,
      distance: (json['distance'] as num?)?.toDouble() ?? -1,
      email: json['email'] as String? ?? '',
      instagram: json['instagram'] as String? ?? '',
      isFavorite: json['is_favorite'] as bool? ?? false,
      isOpenNow: json['is_open_now'] as bool? ?? false,
      isOpen_24_7: json['is_open_24_7'] as bool? ?? false,
      latitude: json['latitude'] as String? ?? '',
      spotsCount: (json['spots_count'] as num?)?.toInt() ?? -1,
      legalName: json['legal_name'] as String? ?? '',
      logo: json['logo'] as String? ?? '',
      longitude: json['longitude'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      sharhId: json['sharh_id'] as String? ?? '',
      telegram: json['telegram'] as String? ?? '',
      website: json['website'] as String? ?? '',
      fuels: (json['fuels'] as List<dynamic>?)
              ?.map((e) =>
                  const FuelsConverter().fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
      galleries: (json['galleries'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      workTimes: (json['work_times'] as List<dynamic>?)
              ?.map((e) => const WorkTimesConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
      facilities: (json['facilities'] as List<dynamic>?)
              ?.map((e) => const FacilitiesConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
      rating: json['rating'] as String? ?? '',
      reviewCount: (json['review_count'] as num?)?.toInt() ?? -1,
      workType: (json['work_type'] as num?)?.toInt() ?? 1,
      youtube: json['youtube'] as String? ?? '',
      lastOpenAt: json['last_open_at'] as String? ?? '',
      lastOpenInfoSource: json['last_open_info_source'] as String? ?? '',
      openStatusVotes: (json['open_status_votes'] as num?)?.toDouble() ?? -1,
      closedStatusVotes:
          (json['closed_status_votes'] as num?)?.toDouble() ?? -1,
      totalOpenStatusVotesCount:
          (json['total_open_status_votes_count'] as num?)?.toInt() ?? -1,
      nextOpenStatusVoteAt: json['next_open_status_vote_at'] as String? ?? '',
      yourReports: (json['your_reports'] as List<dynamic>?)
              ?.map((e) => const YourReportsConverter()
                  .fromJson(e as Map<String, dynamic>?))
              .toList() ??
          const [],
      warningAboutZapravkaInfo:
          json['warning_about_zapravka_info'] as bool? ?? false,
      buyAvailable: json['buy_available'] as bool? ?? false,
    );

Map<String, dynamic> _$MapStationDetailModelToJson(
        MapStationDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'legal_name': instance.legalName,
      'spots_count': instance.spotsCount,
      'address': instance.address,
      'is_open_now': instance.isOpenNow,
      'is_open_24_7': instance.isOpen_24_7,
      'longitude': instance.longitude,
      'latitude': instance.latitude,
      'phone': instance.phone,
      'email': instance.email,
      'website': instance.website,
      'logo': instance.logo,
      'common_station_id': instance.commonStationId,
      'is_favorite': instance.isFavorite,
      'distance': instance.distance,
      'telegram': instance.telegram,
      'instagram': instance.instagram,
      'youtube': instance.youtube,
      'galleries': instance.galleries,
      'fuels': instance.fuels.map(const FuelsConverter().toJson).toList(),
      'work_times':
          instance.workTimes.map(const WorkTimesConverter().toJson).toList(),
      'facilities':
          instance.facilities.map(const FacilitiesConverter().toJson).toList(),
      'sharh_id': instance.sharhId,
      'review_count': instance.reviewCount,
      'rating': instance.rating,
      'work_type': instance.workType,
      'last_open_at': instance.lastOpenAt,
      'last_open_info_source': instance.lastOpenInfoSource,
      'warning_about_zapravka_info': instance.warningAboutZapravkaInfo,
      'open_status_votes': instance.openStatusVotes,
      'closed_status_votes': instance.closedStatusVotes,
      'total_open_status_votes_count': instance.totalOpenStatusVotesCount,
      'next_open_status_vote_at': instance.nextOpenStatusVoteAt,
      'your_reports': instance.yourReports
          .map(const YourReportsConverter().toJson)
          .toList(),
      'buy_available': instance.buyAvailable,
    };
