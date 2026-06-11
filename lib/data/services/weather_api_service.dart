import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../models/city_model.dart';
import '../../models/weather_model.dart';

class WeatherApiService {
  static const _baseUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<WeatherModel> getCurrentWeather(CityModel city) async {
    final uri = Uri.parse(_baseUrl).replace(
      queryParameters: {
        'latitude': city.latitude.toString(),
        'longitude': city.longitude.toString(),
        'current': 'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
        'timezone': 'auto',
      },
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Ошибка загрузки погоды: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return WeatherModel.fromApiJson(json: json, cityName: city.name);
  }
}
