import 'package:flutter/material.dart';

/// An icon that depends on the temperature: hot, mild or cold.
class WeatherIcon extends StatelessWidget {
  final double temperature;

  const WeatherIcon({super.key, required this.temperature});

  @override
  Widget build(BuildContext context) {
    if (temperature >= 30) {
      return const Icon(Icons.wb_sunny, size: 80, color: Colors.orange); // hot
    }
    if (temperature >= 15) {
      return const Icon(Icons.wb_cloudy, size: 80, color: Colors.blueGrey); // mild
    }
    return const Icon(Icons.ac_unit, size: 80, color: Colors.lightBlue); // cold
  }
}
