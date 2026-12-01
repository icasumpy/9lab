import 'package:material_ui/material_ui.dart';

class WeatherModel {
  const WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.weatherMain,
    required this.description,
    required this.weatherIcon,
  });

  final String cityName;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final String weatherMain;
  final String description;
  final String weatherIcon;

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'];
    final wind = json['wind'];
    final weatherList = json['weather'];

    if (main is! Map ||
        wind is! Map ||
        weatherList is! List ||
        weatherList.isEmpty ||
        weatherList.first is! Map) {
      throw Exception('Dữ liệu thời tiết API không đầy đủ.');
    }

    final weather = weatherList.first as Map;

    return WeatherModel(
      cityName: json['name']?.toString() ?? 'Không rõ',
      temperature: (main['temp'] as num?)?.toDouble() ?? 0,
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 0,
      humidity: (main['humidity'] as num?)?.toInt() ?? 0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0,
      weatherMain: weather['main']?.toString() ?? '',
      description: weather['description']?.toString() ?? '',
      weatherIcon: weather['icon']?.toString() ?? '',
    );
  }

  IconData getWeatherIcon() {
    final String code = weatherIcon;
    if (code.isNotEmpty) {
      if (code.startsWith('01')) return Icons.wb_sunny_rounded;
      if (code.startsWith('02')) return Icons.cloud_queue_rounded;
      if (code.startsWith('03') || code.startsWith('04')) {
        return Icons.cloud_rounded;
      }
      if (code.startsWith('09') ||
          code.startsWith('10') ||
          code.startsWith('11')) {
        return Icons.thunderstorm_rounded;
      }
      if (code.startsWith('13')) return Icons.ac_unit_rounded;
      if (code.startsWith('50')) return Icons.blur_on_rounded;
    }

    switch (weatherMain.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny_rounded;
      case 'clouds':
        return Icons.cloud_rounded;
      case 'rain':
      case 'drizzle':
      case 'thunderstorm':
        return Icons.thunderstorm_rounded;
      case 'snow':
        return Icons.ac_unit_rounded;
      case 'mist':
      case 'fog':
      case 'haze':
        return Icons.blur_on_rounded;
      default:
        return Icons.wb_cloudy_rounded;
    }
  }

  String getFormattedDescription() {
    if (description.isEmpty) return weatherMain;
    final String first = description.isEmpty
        ? ''
        : description[0].toUpperCase();
    final String rest = description.length > 1
        ? description.substring(1).toLowerCase()
        : '';
    return '$first$rest';
  }

  String getMessage() {
    if (temperature < 10) return 'Hãy mặc thêm áo ấm.';
    if (temperature < 20) return 'Thời tiết khá mát mẻ.';
    if (temperature < 30) return 'Thời tiết thoải mái.';
    return 'Trời nóng, hãy uống đủ nước.';
  }
}
