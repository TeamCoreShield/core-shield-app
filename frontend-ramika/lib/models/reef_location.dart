
class ReefLocation {
  final String id;
  final String name;
  final String district;
  final String description;

  // Normalized marker position on the map (0.0 to 1.0)
  final double mapX;
  final double mapY;

  // Illustrative values for the prototype only
  final String sampleTemperature;
  final String samplePH;
  final String sampleTurbidity;

  const ReefLocation({
    required this.id,
    required this.name,
    required this.district,
    required this.description,
    required this.mapX,
    required this.mapY,
    required this.sampleTemperature,
    required this.samplePH,
    required this.sampleTurbidity,
  });
}
