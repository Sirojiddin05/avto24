part of 'fuel_payment_bloc.dart';

class FuelPaymentState extends Equatable {
  final FormzSubmissionStatus getStationColumnsStatus;
  final String getStationColumnsErrorMessage;
  final String getTransactionIdErrorMessage;
  final List<StationColumnEntity> stationColumns;
  final int currentColumnIndex;
  final int selectedColumn;
  final int currentFuelType;
  final num litre;
  final FormzSubmissionStatus getTransactionIdStatus;
  final String transactionId;
  final int stationId;

  StationColumnEntity column([bool isSelected = false]) =>
      stationColumns.firstWhere((e) => e.id == (isSelected ? selectedColumn : currentColumnIndex));
  StationColumnFuelEntity get columnType => column(true).fuels.firstWhere((e) => e.id == currentFuelType);
  List<StationColumnEntity> get columns => (stationColumns.where((e) => e.fuels.isNotEmpty)).toList();

  const FuelPaymentState({
    this.getStationColumnsErrorMessage = '',
    this.getTransactionIdErrorMessage = '',
    this.getStationColumnsStatus = FormzSubmissionStatus.initial,
    this.getTransactionIdStatus = FormzSubmissionStatus.initial,
    this.transactionId = '',
    this.stationColumns = const [],
    this.currentColumnIndex = -1,
    this.selectedColumn = -1,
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
    int? currentColumn,
    int? selectedColumn,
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
        currentColumnIndex: currentColumn ?? this.currentColumnIndex,
        selectedColumn: selectedColumn ?? this.selectedColumn,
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
        selectedColumn,
        currentFuelType,
        litre,
        getStationColumnsStatus,
        getTransactionIdStatus,
        transactionId,
        stationId,
      ];
}
