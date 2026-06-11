import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../logic/posts/post_cubit.dart';
import '../../logic/profile/profile_cubit.dart';
import '../../logic/weather/weather_cubit.dart';
import '../../models/auth_user.dart';
import '../../models/city_model.dart';
import 'feed_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'weather_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.user});

  final AuthUser user;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  var _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    context.read<ProfileCubit>().loadProfile(widget.user);
    context.read<PostCubit>().loadPosts();
    context.read<WeatherCubit>().loadWeather(predefinedCities.first);
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const WeatherScreen(),
      const FeedScreen(),
      const ProfileScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.wb_sunny), label: 'Погода'),
          BottomNavigationBarItem(icon: Icon(Icons.dynamic_feed), label: 'Лента'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Настройки'),
        ],
      ),
    );
  }
}
