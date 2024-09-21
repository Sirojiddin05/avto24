enum MapStylesEnum {
  streets(styleUrl: 'mapbox://styles/mapbox/streets-v12'),
  outdoors(styleUrl: 'mapbox://styles/mapbox/outdoors-v12'),
  light(styleUrl: 'mapbox://styles/mapbox/light-v11'),
  dark(styleUrl: 'mapbox://styles/mapbox/dark-v11'),
  satellite(styleUrl: 'mapbox://styles/mapbox/satellite-v9'),
  satelliteStreets(styleUrl: "mapbox://styles/mapbox/satellite-streets-v12");

  final String styleUrl;

  const MapStylesEnum({required this.styleUrl});
}
