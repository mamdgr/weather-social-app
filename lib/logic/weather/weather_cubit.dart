import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/weather_repository.dart';
import '../../models/city_model.dart';
import 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this._repository) : super(const WeatherState.initial());

  final WeatherRepository _repository;

  Future<void> loadWeather(CityModel city) async {
    emit(state.copyWith(status: WeatherStatus.loading, selectedCity: city));

    try {
      final weather = await _repository.getCurrentWeather(city);
      emit(
        state.copyWith(
          status: WeatherStatus.success,
          selectedCity: city,
          weather: weather,
        ),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: WeatherStatus.failure,
          errorMessage: 'Не удалось загрузить погоду: $error',
        ),
      );
    }
  }
}
