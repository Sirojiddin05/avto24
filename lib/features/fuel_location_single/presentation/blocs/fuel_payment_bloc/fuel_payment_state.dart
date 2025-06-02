part of 'fuel_payment_bloc.dart';

class FuelPaymentState extends Equatable {
  final FormzSubmissionStatus getStationColumnsStatus;
  final String getStationColumnsErrorMessage;
  final String getTransactionIdErrorMessage;
  final List<StationColumnEntity> stationColumns;
  final int currentColumnIndex;
  final int selectedColumnIndex;
  final int currentFuelType;
  final num litre;
  final FormzSubmissionStatus getTransactionIdStatus;
  final String transactionId;
  final int stationId;

  StationColumnEntity column([bool isSelected = false]) =>
      stationColumns[isSelected ? selectedColumnIndex : currentColumnIndex];
  StationColumnFuelEntity get columnType => column(true).fuels[currentFuelType];
  List<StationColumnEntity> get columns => (stationColumns.where((e) => e.fuels.isNotEmpty)).toList();

  const FuelPaymentState({
    this.getStationColumnsErrorMessage = '',
    this.getTransactionIdErrorMessage = '',
    this.getStationColumnsStatus = FormzSubmissionStatus.initial,
    this.getTransactionIdStatus = FormzSubmissionStatus.initial,
    this.transactionId = '',
    this.stationColumns = const [],
    this.currentColumnIndex = -1,
    this.selectedColumnIndex = -1,
    this.currentFuelType = -1,
    this.litre = 20,
    this.stationId = -1,
  });

  FuelPaymentState copyWith({
    String? getStationColumnsErrorMessage,
    String? getTransactionIdErrorMessage,
    FormzSubmissionStatus? getStationColumnsStatus,
    FormzSubmissionStatus? getTransactionIdStatus,
    String? transactionId,
    List<StationColumnEntity>? stationColumns,
    int? currentColumnIndex,
    int? selectedColumnIndex,
    int? currentFuelType,
    num? litre,
    int? stationId,
  }) =>
      FuelPaymentState(
        getTransactionIdErrorMessage: getTransactionIdErrorMessage ?? this.getTransactionIdErrorMessage,
        getStationColumnsErrorMessage: getStationColumnsErrorMessage ?? this.getStationColumnsErrorMessage,
        getStationColumnsStatus: getStationColumnsStatus ?? this.getStationColumnsStatus,
        getTransactionIdStatus: getTransactionIdStatus ?? this.getTransactionIdStatus,
        transactionId: transactionId ?? this.transactionId,
        stationColumns: stationColumns ?? this.stationColumns,
        currentColumnIndex: currentColumnIndex ?? this.currentColumnIndex,
        selectedColumnIndex: selectedColumnIndex ?? this.selectedColumnIndex,
        currentFuelType: currentFuelType ?? this.currentFuelType,
        litre: litre ?? this.litre,
        stationId: stationId ?? this.stationId,
      );

  @override
  List<Object?> get props => [
        getTransactionIdErrorMessage,
        getStationColumnsErrorMessage,
        stationColumns,
        currentColumnIndex,
        selectedColumnIndex,
        currentFuelType,
        litre,
        getStationColumnsStatus,
        getTransactionIdStatus,
        transactionId,
        stationId,
      ];
}
