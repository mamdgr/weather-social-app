import 'package:equatable/equatable.dart';

class WeatherModel extends Equatable {
  const WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.description,
    required this.time,
  });

  final String cityName;
  final double temperature;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final String description;
  final DateTime time;

  factory WeatherModel.fromApiJson({
    required Map<String, dynamic> json,
    required String cityName,
  }) {
    final current = json['current'] as Map<String, dynamic>;
    final code = (current['weather_code'] as num).toInt();

    return WeatherModel(
      cityName: cityName,
      temperature: (current['temperature_2m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      weatherCode: code,
      description: _descriptionByCode(code),
      time: DateTime.parse(current['time'] as String),
    );
  }

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['cityName'] as String,
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toInt(),
      windSpeed: (json['windSpeed'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      description: json['description'] as String,
      time: DateTime.parse(json['time'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'cityName': cityName,
        'temperature': temperature,
        'humidity': humidity,
        'windSpeed': windSpeed,
        'weatherCode': weatherCode,
        'description': description,
        'time': time.toIso8601String(),
      };

  static String _descriptionByCode(int code) {
    if (code == 0) return 'Ясно';
    if ([1, 2, 3].contains(code)) return 'Переменная облачность';
    if ([45, 48].contains(code)) return 'Туман';
    if ([51, 53, 55, 56, 57].contains(code)) return 'Морось';
    if ([61, 63, 65, 66, 67].contains(code)) return 'Дождь';
    if ([71, 73, 75, 77].contains(code)) return 'Снег';
    if ([80, 81, 82].contains(code)) return 'Ливень';
    if ([95, 96, 99].contains(code)) return 'Гроза';
    return 'Неизвестно';
  }

  @override
  List<Object?> get props => [
        cityName,
        temperature,
        humidity,
        windSpeed,
        weatherCode,
        description,
        time,
      ];
}
