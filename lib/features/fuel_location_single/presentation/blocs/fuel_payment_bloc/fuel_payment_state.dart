part of 'fuel_payment_bloc.dart';

class FuelPaymentState extends Equatable {
  final FormzSubmissionStatus getStationColumnsStatus;
  final List<StationColumnEntity> stationColumns;
  final int currentColumn;
  final int selectedType;
  final num litre;
  final FormzSubmissionStatus getTransactionIdStatus;
  final String transactionId;
  final int stationId;

  StationColumnEntity get column => stationColumns.firstWhere((e) => e.id == currentColumn);
  StationColumnFuelEntity get columnType => column.fuels.firstWhere((e) => e.fuel.id == selectedType);

  const FuelPaymentState({
    this.getStationColumnsStatus = FormzSubmissionStatus.initial,
    this.getTransactionIdStatus = FormzSubmissionStatus.initial,
    this.transactionId = '',
    this.stationColumns = const [],
    this.currentColumn = -1,
    this.selectedType = -1,
    this.litre = 20,
    this.stationId = -1,
  });

  FuelPaymentState copyWith({
    FormzSubmissionStatus? getStationColumnsStatus,
    FormzSubmissionStatus? getTransactionIdStatus,
    String? transactionId,
    List<StationColumnEntity>? stationColumns,
    int? currentColumn,
    int? selectedType,
    num? litre,
    int? stationId,
  }) =>
      FuelPaymentState(
        getStationColumnsStatus: getStationColumnsStatus ?? this.getStationColumnsStatus,
        getTransactionIdStatus: getTransactionIdStatus ?? this.getTransactionIdStatus,
        transactionId: transactionId ?? this.transactionId,
        stationColumns: stationColumns ?? this.stationColumns,
        currentColumn: currentColumn ?? this.currentColumn,
        selectedType: selectedType ?? this.selectedType,
        litre: litre ?? this.litre,
        stationId: stationId ?? this.stationId,
      );

  @override
  List<Object?> get props => [
        stationColumns,
        currentColumn,
        selectedType,
        litre,
        getStationColumnsStatus,
        getTransactionIdStatus,
        transactionId,
        stationId,
      ];
}
