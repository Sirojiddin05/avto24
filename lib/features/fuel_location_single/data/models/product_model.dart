import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:avto_24_navigator_package/features/fuel_location_single/domain/entities/product_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class ProductModel extends ProductEntity {
  const ProductModel({super.id, super.createdAt, super.image, super.name});

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
