import 'package:equatable/equatable.dart';

class StationCategoryEntity extends Equatable {
  final String name;
  final String icon;

  const StationCategoryEntity({
    this.name = '',
    this.icon = '',
  });

  @override
  List<Object?> get props => [
        name,
        icon,
      ];
}
