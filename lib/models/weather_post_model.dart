import 'package:equatable/equatable.dart';

class WeatherPostModel extends Equatable {
  const WeatherPostModel({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.cityName,
    required this.temperature,
    required this.weatherDescription,
    required this.comment,
    required this.createdAt,
    this.authorAvatarPath,
  });

  final String id;
  final String authorId;
  final String authorName;
  final String? authorAvatarPath;
  final String cityName;
  final double temperature;
  final String weatherDescription;
  final String comment;
  final DateTime createdAt;

  factory WeatherPostModel.fromJson(Map<String, dynamic> json) {
    return WeatherPostModel(
      id: json['id'] as String,
      authorId: json['authorId'] as String,
      authorName: json['authorName'] as String,
      authorAvatarPath: json['authorAvatarPath'] as String?,
      cityName: json['cityName'] as String,
      temperature: (json['temperature'] as num).toDouble(),
      weatherDescription: json['weatherDescription'] as String,
      comment: json['comment'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'authorId': authorId,
        'authorName': authorName,
        'authorAvatarPath': authorAvatarPath,
        'cityName': cityName,
        'temperature': temperature,
        'weatherDescription': weatherDescription,
        'comment': comment,
        'createdAt': createdAt.toIso8601String(),
      };

  @override
  List<Object?> get props => [
        id,
        authorId,
        authorName,
        authorAvatarPath,
        cityName,
        temperature,
        weatherDescription,
        comment,
        createdAt,
      ];
}
