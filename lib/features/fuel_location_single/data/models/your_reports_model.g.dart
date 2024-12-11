// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'your_reports_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

YourReportsModel _$YourReportsModelFromJson(Map<String, dynamic> json) =>
    YourReportsModel(
      id: (json['id'] as num?)?.toInt() ?? -1,
      available: json['available'] as bool? ?? false,
      createdAt: json['created_at'] as String? ?? '',
      nextOpenStatusVoteAt: json['next_open_status_vote_at'] as String? ?? '',
      price: (json['price'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$YourReportsModelToJson(YourReportsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'available': instance.available,
      'price': instance.price,
      'created_at': instance.createdAt,
      'next_open_status_vote_at': instance.nextOpenStatusVoteAt,
    };
