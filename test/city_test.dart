import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/city_providers.dart';

void main() {
  test('starts with Cairo and selectCity changes the state', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(selectedCityProvider).name, "Cairo");

    container.read(selectedCityProvider.notifier).selectCity(cities.last);

    expect(container.read(selectedCityProvider).name, "London");
  });
}
