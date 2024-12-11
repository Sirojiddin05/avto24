class SendAppealParams {
  final int location;
  final int appealId;
  final String appeal;
  final String stationType;

  SendAppealParams({
    required this.location,
    required this.appeal,
    required this.appealId,
    required this.stationType,
  });
}
