part of 'fuel_bloc.dart';

class FuelSingleState extends Equatable {
  final FormzSubmissionStatus fuelDetailStatus;
  final FormzSubmissionStatus sendSaveStatus;
  final MapStationDetailEntity fuelDetail;

  const FuelSingleState({
    this.fuelDetailStatus = FormzSubmissionStatus.initial,
    this.sendSaveStatus = FormzSubmissionStatus.initial,
    this.fuelDetail = const MapStationDetailEntity(),
  });

  @override
  List<Object?> get props => [fuelDetailStatus, fuelDetail, sendSaveStatus];

  FuelSingleState copyWith({
    FormzSubmissionStatus? fuelDetailStatus,
    FormzSubmissionStatus? sendSaveStatus,
    MapStationDetailEntity? fuelDetail,
  }) {
    return FuelSingleState(
        fuelDetailStatus: fuelDetailStatus ?? this.fuelDetailStatus,
        sendSaveStatus: sendSaveStatus ?? this.sendSaveStatus,
        fuelDetail: fuelDetail ?? this.fuelDetail);
  }
}
