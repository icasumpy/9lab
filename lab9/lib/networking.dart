import 'dart:convert';

import 'package:http/http.dart' as http;

import 'constants/constants.dart';

class NetworkHelper {
  Future<Map<String, dynamic>> getWeatherByCity(String city) async {
    final Uri url = Uri.parse(openWeatherBaseUrl).replace(
      queryParameters: {
        'q': city,
        'appid': openWeatherApiKey,
        'units': 'metric',
      },
    );

    return _getWeather(url);
  }

  Future<Map<String, dynamic>> getWeatherByPosition(
    double latitude,
    double longitude,
  ) async {
    final Uri url = Uri.parse(openWeatherBaseUrl).replace(
      queryParameters: {
        'lat': latitude.toString(),
        'lon': longitude.toString(),
        'appid': openWeatherApiKey,
        'units': 'metric',
      },
    );

    return _getWeather(url);
  }

  Future<Map<String, dynamic>> _getWeather(Uri url) async {
    if (openWeatherApiKey.isEmpty) {
      throw Exception(
        'Thiếu API key. Chạy app bằng --dart-define=OPENWEATHER_API_KEY=KEY',
      );
    }

    try {
      final http.Response response = await http
          .get(url)
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final dynamic decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        throw Exception('Dữ liệu API không hợp lệ.');
      }

      if (response.statusCode == 404) {
        throw Exception('Không tìm thấy thành phố này.');
      }
      if (response.statusCode == 401) {
        throw Exception('API key không hợp lệ hoặc chưa được kích hoạt.');
      }

      throw Exception(
        'Không thể lấy dữ liệu thời tiết (HTTP ${response.statusCode}).',
      );
    } on http.ClientException {
      throw Exception('Không thể kết nối Internet.');
    } on FormatException {
      throw Exception('Dữ liệu API không hợp lệ.');
    } catch (error) {
      if (error is Exception) {
        rethrow;
      }
      throw Exception('Đã xảy ra lỗi khi gọi API thời tiết.');
    }
  }
}
