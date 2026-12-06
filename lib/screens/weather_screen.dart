import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/city_providers.dart';
import '../providers/weather_providers.dart';
import '../repo/weather_repo.dart';
import 'weather_icon.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // watch = rebuild this screen every time one of these changes.
    final selectedCity = ref.watch(selectedCityProvider);
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Refresh",
            // invalidate = "this data is old, load it again".
            onPressed: () => ref.invalidate(weatherProvider),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              children: [
                for (final city in cities)
                  ChoiceChip(
                    label: Text(city.name),
                    selected: city.name == selectedCity.name,
                    // read (not watch) inside a button: we only want to DO
                    // something, not to rebuild when it changes.
                    onSelected: (_) => ref
                        .read(selectedCityProvider.notifier)
                        .selectCity(city),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    selectedCity.name,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  weatherAsync.when(
                    loading: () => const CircularProgressIndicator(),
                    data: (weather) => Column(
                      children: [
                        WeatherIcon(temperature: weather.temperature),
                        const SizedBox(height: 8),
                        Text(
                          "Temperature: ${weather.temperature} °C",
                          style: const TextStyle(fontSize: 28),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Wind: ${weather.windSpeed} km/h",
                          style: const TextStyle(fontSize: 22),
                        ),
                      ],
                    ),
                    error: (error, stackTrace) => Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Icon(Icons.cloud_off, size: 60, color: Colors.red),
                          const SizedBox(height: 8),
                          Text(
                            error is WeatherException
                                ? error.message
                                : "Something went wrong. Please try again.",
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () => ref.invalidate(weatherProvider),
                            child: const Text("Try again"),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
