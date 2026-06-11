import 'package:equatable/equatable.dart';

class CityModel extends Equatable {
  const CityModel({
    required this.name,
    required this.latitude,
    required this.longitude,
  });

  final String name;
  final double latitude;
  final double longitude;

  Map<String, dynamic> toJson() => {
        'name': name,
        'latitude': latitude,
        'longitude': longitude,
      };

  factory CityModel.fromJson(Map<String, dynamic> json) {
    return CityModel(
      name: json['name'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [name, latitude, longitude];
}

const predefinedCities = [
  CityModel(name: 'Москва', latitude: 55.7558, longitude: 37.6173),
  CityModel(name: 'Санкт-Петербург', latitude: 59.9343, longitude: 30.3351),
  CityModel(name: 'Казань', latitude: 55.7961, longitude: 49.1064),
  CityModel(name: 'Екатеринбург', latitude: 56.8389, longitude: 60.6057),
  CityModel(name: 'Рига', latitude: 56.9496, longitude: 24.1052),
];
