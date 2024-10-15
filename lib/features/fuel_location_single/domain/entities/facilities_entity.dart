import 'package:equatable/equatable.dart';

class FacilitiesEntity extends Equatable {
  const FacilitiesEntity(
      {this.id = -1,
      this.icon = '',
      this.title = '',
      this.subFacilities = const []});

  final int id;
  final String title;
  final String icon;
  final List<String> subFacilities;

  @override
  List<Object?> get props => [id, icon, title, subFacilities];
}
