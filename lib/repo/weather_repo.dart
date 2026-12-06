import 'package:dio/dio.dart';

import '../models/weather.dart';

/// A clear message for the user instead of a technical error.
class WeatherException implements Exception {
  final String message;

  const WeatherException(this.message);

  @override
  String toString() => message;
}

/// Talks to the Open-Meteo API. It knows nothing about the screen or Riverpod.
class WeatherRepo {
  final Dio dio;

  const WeatherRepo(this.dio);

  Future<Weather> getWeather(double latitude, double longitude) async {
    try {
      final response = await dio.get(
        "https://api.open-meteo.com/v1/forecast",
        queryParameters: {
          "latitude": latitude,
          "longitude": longitude,
          "current": "temperature_2m,wind_speed_10m",
        },
      );
      return Weather.fromJson(response.data);
    } on DioException catch (e) {
      switch (e.type) {
        case DioExceptionType.connectionError:
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw const WeatherException(
            "No internet connection. Please check your network and try again.",
          );
        default:
          throw const WeatherException(
            "The weather service has a problem. Please try again later.",
          );
      }
    } catch (_) {
      throw const WeatherException(
        "We got an answer we could not understand. Please try again.",
      );
    }
  }
}
