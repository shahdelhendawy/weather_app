import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/weather.dart';
import '../repo/weather_repo.dart';
import 'city_providers.dart';
import 'dio_provider.dart';

/// Builds a WeatherRepo and gives it the shared Dio.
final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepo(dio);
});

/// Loads the weather of the SELECTED city.
/// It watches selectedCityProvider, so when the city changes
/// Riverpod runs this again by itself. We never call the API by hand.
final weatherProvider = FutureProvider<Weather>((ref) {
  final repo = ref.watch(weatherRepoProvider);
  final city = ref.watch(selectedCityProvider);
  return repo.getWeather(city.latitude, city.longitude);
});
