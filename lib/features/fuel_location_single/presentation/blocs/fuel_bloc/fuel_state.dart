part of 'fuel_bloc.dart';

class FuelSingleState extends Equatable {
  final FormzSubmissionStatus fuelDetailStatus;
  final FormzSubmissionStatus sendSaveStatus;
  final FormzSubmissionStatus sendFuelStatus;
  final MapStationDetailEntity fuelDetail;

  const FuelSingleState({
    this.fuelDetailStatus = FormzSubmissionStatus.initial,
    this.sendSaveStatus = FormzSubmissionStatus.initial,
    this.fuelDetail = const MapStationDetailEntity(),
    this.sendFuelStatus = FormzSubmissionStatus.initial,
  });

  @override
  List<Object?> get props =>
      [fuelDetailStatus, fuelDetail, sendSaveStatus, sendFuelStatus];

  FuelSingleState copyWith({
    FormzSubmissionStatus? fuelDetailStatus,
    FormzSubmissionStatus? sendSaveStatus,
    FormzSubmissionStatus? sendFuelStatus,
    MapStationDetailEntity? fuelDetail,
  }) {
    return FuelSingleState(
        fuelDetailStatus: fuelDetailStatus ?? this.fuelDetailStatus,
        sendSaveStatus: sendSaveStatus ?? this.sendSaveStatus,
        sendFuelStatus: sendFuelStatus ?? this.sendFuelStatus,
        fuelDetail: fuelDetail ?? this.fuelDetail);
  }
}
