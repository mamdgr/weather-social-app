import 'package:equatable/equatable.dart';

import '../../models/city_model.dart';
import '../../models/weather_model.dart';

enum WeatherStatus { initial, loading, success, failure }

class WeatherState extends Equatable {
  const WeatherState({
    required this.status,
    required this.selectedCity,
    this.weather,
    this.errorMessage,
  });

  const WeatherState.initial()
      : this(status: WeatherStatus.initial, selectedCity: predefinedCities.first);

  final WeatherStatus status;
  final CityModel selectedCity;
  final WeatherModel? weather;
  final String? errorMessage;

  WeatherState copyWith({
    WeatherStatus? status,
    CityModel? selectedCity,
    WeatherModel? weather,
    String? errorMessage,
  }) {
    return WeatherState(
      status: status ?? this.status,
      selectedCity: selectedCity ?? this.selectedCity,
      weather: weather ?? this.weather,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, selectedCity, weather, errorMessage];
}
