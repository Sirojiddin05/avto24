enum SocketType {
  connector,
  meter_values_data,
  command_result,
  parking_data,
  transaction_cheque;

  bool get isConnector => this == SocketType.connector;
  bool get isMeterValuesData => this == SocketType.meter_values_data;
  bool get isCommandResult => this == SocketType.command_result;
  bool get isTransactionCheque => this == SocketType.transaction_cheque;
  bool get isParkingData => this == SocketType.parking_data;
}

enum CommandResultType {
  REMOTE_START_TRANSACTION,
  REMOTE_STOP_TRANSACTION;

  bool get isStart => this == CommandResultType.REMOTE_START_TRANSACTION;
  bool get isStop => this == CommandResultType.REMOTE_STOP_TRANSACTION;
}
