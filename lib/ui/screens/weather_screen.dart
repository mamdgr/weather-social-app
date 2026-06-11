import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/weather/weather_cubit.dart';
import '../../logic/weather/weather_state.dart';
import '../../models/city_model.dart';
import '../widgets/weather_card.dart';
import 'create_post_screen.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Текущая погода')),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          return RefreshIndicator(
            onRefresh: () => context.read<WeatherCubit>().loadWeather(state.selectedCity),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                DropdownButtonFormField<CityModel>(
                  value: state.selectedCity,
                  decoration: const InputDecoration(labelText: 'Город'),
                  items: predefinedCities.map((city) {
                    return DropdownMenuItem(value: city, child: Text(city.name));
                  }).toList(),
                  onChanged: (city) {
                    if (city != null) {
                      context.read<WeatherCubit>().loadWeather(city);
                    }
                  },
                ),
                const SizedBox(height: 16),
                if (state.status == WeatherStatus.loading)
                  const Center(child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(),
                  )),
                if (state.status == WeatherStatus.failure)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(state.errorMessage ?? 'Ошибка'),
                    ),
                  ),
                if (state.weather != null) ...[
                  WeatherCard(weather: state.weather!),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CreatePostScreen(weather: state.weather!),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_comment),
                    label: const Text('Опубликовать погоду'),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
