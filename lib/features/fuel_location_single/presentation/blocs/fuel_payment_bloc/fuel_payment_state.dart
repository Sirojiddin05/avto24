part of 'fuel_payment_bloc.dart';

class FuelPaymentState extends Equatable {
  final FormzSubmissionStatus getStationColumnsStatus;
  final String getStationColumnsErrorMessage;
  final List<StationColumnEntity> stationColumns;
  final int currentColumn;
  final int currentFuelType;
  final num litre;
  final FormzSubmissionStatus getTransactionIdStatus;
  final String transactionId;
  final int stationId;

  StationColumnEntity get column => stationColumns.firstWhere((e) => e.id == currentColumn);
  StationColumnFuelEntity get columnType => column.fuels.firstWhere((e) => e.id == currentFuelType);

  const FuelPaymentState({
    this.getStationColumnsErrorMessage = '',
    this.getStationColumnsStatus = FormzSubmissionStatus.initial,
    this.getTransactionIdStatus = FormzSubmissionStatus.initial,
    this.transactionId = '',
    this.stationColumns = const [],
    this.currentColumn = -1,
    this.currentFuelType = -1,
    this.litre = 20,
    this.stationId = -1,
  });

  FuelPaymentState copyWith({
    String? getStationColumnsErrorMessage,
    FormzSubmissionStatus? getStationColumnsStatus,
    FormzSubmissionStatus? getTransactionIdStatus,
    String? transactionId,
    List<StationColumnEntity>? stationColumns,
    int? currentColumn,
    int? currentFuelType,
    num? litre,
    int? stationId,
  }) =>
      FuelPaymentState(
        getStationColumnsErrorMessage: getStationColumnsErrorMessage ?? this.getStationColumnsErrorMessage,
        getStationColumnsStatus: getStationColumnsStatus ?? this.getStationColumnsStatus,
        getTransactionIdStatus: getTransactionIdStatus ?? this.getTransactionIdStatus,
        transactionId: transactionId ?? this.transactionId,
        stationColumns: stationColumns ?? this.stationColumns,
        currentColumn: currentColumn ?? this.currentColumn,
        currentFuelType: currentFuelType ?? this.currentFuelType,
        litre: litre ?? this.litre,
        stationId: stationId ?? this.stationId,
      );

  @override
  List<Object?> get props => [
        getStationColumnsErrorMessage,
        stationColumns,
        currentColumn,
        currentFuelType,
        litre,
        getStationColumnsStatus,
        getTransactionIdStatus,
        transactionId,
        stationId,
      ];
}
