class GetFuelLocationsParams {
  final bool isOpenNow;
  final bool isOpen_24_7;
  final List<int> facilities;

  const GetFuelLocationsParams({
    this.isOpenNow = false,
    this.isOpen_24_7 = false,
    this.facilities = const [],
  });
}
