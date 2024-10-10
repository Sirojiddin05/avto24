import 'package:equatable/equatable.dart';
import 'package:i_watt_app/features/fuel_location_single/data/models/product_model.dart';
import 'package:i_watt_app/features/fuel_location_single/domain/entities/image_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  @ImageConverter()
  final ImageEntity image;
  final String createdAt;

  bool isNotEmpty() => id.isNotEmpty;

  const ProductEntity(
      {this.id = '',
      this.name = '',
      this.image = const ImageEntity(),
      this.createdAt = ''});

  @override
  List<Object?> get props => [id, name, image, createdAt];
}

class ProductEntityConverter<S>
    implements JsonConverter<ProductEntity, Map<String, dynamic>?> {
  const ProductEntityConverter();

  @override
  ProductEntity fromJson(Map<String, dynamic>? json) =>
      ProductModel.fromJson(json ?? {});

  @override
  Map<String, dynamic>? toJson(ProductEntity object) => ProductModel(
          id: object.id,
          name: object.name,
          image: object.image,
          createdAt: object.createdAt)
      .toJson();
}
