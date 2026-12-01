import 'package:flutter_test/flutter_test.dart';

import 'package:lab9/weather_model.dart';

void main() {
  test('WeatherModel parses an OpenWeatherMap response', () {
    final weather = WeatherModel.fromJson({
      'name': 'London',
      'main': {'temp': 15.2, 'feels_like': 14.1, 'humidity': 62},
      'wind': {'speed': 4.63},
      'weather': [
        {'main': 'Clouds', 'description': 'few clouds', 'icon': '02d'},
      ],
    });

    expect(weather.cityName, 'London');
    expect(weather.temperature, 15.2);
    expect(weather.humidity, 62);
    expect(weather.windSpeed, 4.63);
    expect(weather.getFormattedDescription(), 'Few clouds');
  });

  test('WeatherModel rejects incomplete API data', () {
    expect(() => WeatherModel.fromJson({'name': 'London'}), throwsException);
  });
}
