import '../../models/city_model.dart';
import '../../models/weather_model.dart';
import '../services/weather_api_service.dart';

class WeatherRepository {
  WeatherRepository(this._apiService);

  final WeatherApiService _apiService;

  Future<WeatherModel> getCurrentWeather(CityModel city) {
    return _apiService.getCurrentWeather(city);
  }
}
