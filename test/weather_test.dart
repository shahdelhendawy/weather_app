import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  test('Weather.fromJson reads the real Open-Meteo answer', () {
    final weather = Weather.fromJson({
      "latitude": 30.02866,
      "longitude": 31.219194,
      "current": {
        "time": "2026-12-06T17:45",
        "interval": 900,
        "temperature_2m": 15.0,
        "wind_speed_10m": 3.2,
      },
    });

    expect(weather.temperature, 15.0);
    expect(weather.windSpeed, 3.2);
  });

  test('Weather.fromJson accepts whole numbers (int) too', () {
    final weather = Weather.fromJson({
      "current": {"temperature_2m": 15, "wind_speed_10m": 3},
    });

    expect(weather.temperature, 15.0);
    expect(weather.windSpeed, 3.0);
  });
}
