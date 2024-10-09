part of 'fuel_types_bloc.dart';

class FuelTypesState extends Equatable {
  final FormzSubmissionStatus getFuelTypesStatus;
  final List<IdNameEntity> fuelTypes;
  final bool hasMoreToFetch;
  final String next;

  const FuelTypesState({
    this.getFuelTypesStatus = FormzSubmissionStatus.initial,
    this.fuelTypes = const [],
    this.hasMoreToFetch = false,
    this.next = '',
  });

  FuelTypesState copyWith({
    FormzSubmissionStatus? getFuelTypesStatus,
    List<IdNameEntity>? fuelTypes,
    bool? hasMoreToFetch,
    String? next,
  }) {
    return FuelTypesState(
      getFuelTypesStatus: getFuelTypesStatus ?? this.getFuelTypesStatus,
      fuelTypes: fuelTypes ?? this.fuelTypes,
      hasMoreToFetch: hasMoreToFetch ?? this.hasMoreToFetch,
      next: next ?? this.next,
    );
  }

  @override
  List<Object> get props => [
        getFuelTypesStatus,
        fuelTypes,
        hasMoreToFetch,
        next,
      ];
}
