/// The current weather of one place.
class Weather {
  final double temperature; // in °C
  final double windSpeed; // in km/h

  const Weather({required this.temperature, required this.windSpeed});

  /// Builds a Weather from the API answer.
  /// The values are inside json["current"].
  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json["current"] as Map<String, dynamic>;
    return Weather(
      // The API may send 15 (int) or 15.0 (double).
      // `as num` accepts both, then toDouble() makes it a double.
      temperature: (current["temperature_2m"] as num).toDouble(),
      windSpeed: (current["wind_speed_10m"] as num).toDouble(),
    );
  }
}
