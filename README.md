# Weather App

A live weather app built with Flutter, Riverpod and Dio. It loads the real weather from the Open-Meteo API (no key needed).

## What it does
- Shows the temperature and the wind speed of the selected city.
- Choose a city: Cairo, Amman, Riyadh, Dubai or London. Changing the city reloads the weather automatically, because `weatherProvider` watches `selectedCityProvider`.
- Bonus: refresh button, friendly error message with a "Try again" button, and an icon that depends on the temperature.

Everything is done with Riverpod (no `setState`, no `FutureBuilder`).

## Structure

    lib/
      main.dart
      models/      weather.dart, city.dart
      repo/        weather_repo.dart
      providers/   dio_provider.dart, weather_providers.dart, city_providers.dart
      screens/     weather_screen.dart, weather_icon.dart

## Screenshots

| Loading | Data |
|---|---|
| ![Loading]("C:\Users\raya\weather_app\lib\screens\loading.png") | ![Data]("C:\Users\raya\weather_app\lib\screens\data.png") |

## Run

    flutter pub get
    flutter run -d chrome
