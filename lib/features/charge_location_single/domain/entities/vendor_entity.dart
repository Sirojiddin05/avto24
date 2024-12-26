import 'package:avto_24_navigator_package/features/charge_location_single/data/models/vendor_model.dart';
import 'package:avto_24_navigator_package/features/common/domain/entities/id_name_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class VendorEntity {
  final int id;
  final String name;
  final String minimumBalance;
  final String email;
  final String website;
  final String logo;
  final String phone;
  @IdNameConverter()
  final List<IdNameEntity> socialMedia;
  final bool isActive;
  final bool integrated;
  final String appStoreUrl;
  final String playMarketUrl;
  final String organizationName;
  final String appName;

  const VendorEntity({
    this.name = '',
    this.minimumBalance = '',
    this.email = '',
    this.website = '',
    this.logo = '',
    this.phone = '',
    this.socialMedia = const [],
    this.integrated = false,
    this.appStoreUrl = '',
    this.playMarketUrl = '',
    this.organizationName = '',
    this.appName = '',
    this.id = -1,
    this.isActive = true,
  });
}

class VendorConverter implements JsonConverter<VendorEntity, Map<String, dynamic>> {
  const VendorConverter();

  @override
  VendorEntity fromJson(Map<String, dynamic> json) => VendorModel.fromJson(json);

  @override
  Map<String, dynamic> toJson(VendorEntity object) => {};
}
