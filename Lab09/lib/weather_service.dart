import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    // Đọc key tại thời điểm gọi để không ném lỗi lúc khởi tạo đối tượng.
    final String? apiKey = dotenv.env['API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'your_openweathermap_api_key_here') {
      throw Exception(
        'Missing API_KEY. Copy .env.example to .env and set your own '
        'OpenWeatherMap key.',
      );
    }

    final Uri uri = Uri.parse(_apiUrl).replace(queryParameters: <String, String>{
      'q': city,
      'appid': apiKey,
      'units': 'metric',
    });

    final http.Response response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load weather data (HTTP ${response.statusCode})');
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }
}
