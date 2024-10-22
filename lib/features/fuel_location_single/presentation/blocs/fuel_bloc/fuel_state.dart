part of 'fuel_bloc.dart';

class FuelSingleState extends Equatable {
  final FormzSubmissionStatus fuelDetailStatus;
  final FormzSubmissionStatus sendSaveStatus;
  final FormzSubmissionStatus sendFuelStatus;
  final FuelLocationSingleEntity fuelDetail;

  const FuelSingleState({
    this.fuelDetailStatus = FormzSubmissionStatus.initial,
    this.sendSaveStatus = FormzSubmissionStatus.initial,
    this.fuelDetail = const FuelLocationSingleEntity(),
    this.sendFuelStatus = FormzSubmissionStatus.initial,
  });

  FuelSingleState copyWith({
    FormzSubmissionStatus? fuelDetailStatus,
    FormzSubmissionStatus? sendSaveStatus,
    FormzSubmissionStatus? sendFuelStatus,
    FuelLocationSingleEntity? fuelDetail,
  }) {
    return FuelSingleState(
        fuelDetailStatus: fuelDetailStatus ?? this.fuelDetailStatus,
        sendSaveStatus: sendSaveStatus ?? this.sendSaveStatus,
        sendFuelStatus: sendFuelStatus ?? this.sendFuelStatus,
        fuelDetail: fuelDetail ?? this.fuelDetail);
  }

  @override
  List<Object?> get props => [fuelDetailStatus, fuelDetail, sendSaveStatus, sendFuelStatus];
}
