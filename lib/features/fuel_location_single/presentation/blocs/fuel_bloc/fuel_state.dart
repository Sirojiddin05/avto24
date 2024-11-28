part of 'fuel_bloc.dart';

class FuelSingleState extends Equatable {
  final FormzSubmissionStatus fuelDetailStatus;
  final FormzSubmissionStatus sendSaveStatus;
  final FormzSubmissionStatus sendFuelStatus;
  final FuelLocationSingleEntity fuelDetail;
  final List<ChangedFuelDataEntity> changedFuels;

  const FuelSingleState({
    this.fuelDetailStatus = FormzSubmissionStatus.initial,
    this.sendSaveStatus = FormzSubmissionStatus.initial,
    this.fuelDetail = const FuelLocationSingleEntity(),
    this.sendFuelStatus = FormzSubmissionStatus.initial,
    this.changedFuels = const [],
  });

  FuelSingleState copyWith({
    FormzSubmissionStatus? fuelDetailStatus,
    FormzSubmissionStatus? sendSaveStatus,
    FormzSubmissionStatus? sendFuelStatus,
    FuelLocationSingleEntity? fuelDetail,
    List<ChangedFuelDataEntity>? changedFuels,
  }) {
    return FuelSingleState(
      fuelDetailStatus: fuelDetailStatus ?? this.fuelDetailStatus,
      sendSaveStatus: sendSaveStatus ?? this.sendSaveStatus,
      sendFuelStatus: sendFuelStatus ?? this.sendFuelStatus,
      fuelDetail: fuelDetail ?? this.fuelDetail,
      changedFuels: changedFuels ?? this.changedFuels,
    );
  }

  @override
  List<Object?> get props => [
        fuelDetailStatus,
        fuelDetail,
        sendSaveStatus,
        sendFuelStatus,
        changedFuels,
      ];
}
