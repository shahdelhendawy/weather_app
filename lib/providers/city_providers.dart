import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';

/// Holds the city the user chose. Its state is a City.
class CityNotifier extends Notifier<City> {
  @override
  City build() => cities.first; // the first value: Cairo

  /// Changing the state tells everyone who watches this provider.
  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider = NotifierProvider<CityNotifier, City>(
  CityNotifier.new,
);
