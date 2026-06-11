import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/repositories/auth_repository.dart';
import 'data/repositories/post_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/repositories/weather_repository.dart';
import 'data/services/local_storage_service.dart';
import 'data/services/weather_api_service.dart';
import 'logic/auth/auth_cubit.dart';
import 'logic/auth/auth_state.dart';
import 'logic/posts/post_cubit.dart';
import 'logic/profile/profile_cubit.dart';
import 'logic/weather/weather_cubit.dart';
import 'ui/screens/auth/login_screen.dart';
import 'ui/screens/main_shell.dart';

class WeatherSocialApp extends StatelessWidget {
  const WeatherSocialApp({
    super.key,
    required this.preferences,
    required this.firebaseReady,
  });

  final SharedPreferences preferences;
  final bool firebaseReady;

  @override
  Widget build(BuildContext context) {
    final localStorage = LocalStorageService(preferences);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => AuthRepository(
            preferences: preferences,
            firebaseReady: firebaseReady,
          ),
        ),
        RepositoryProvider(create: (_) => WeatherRepository(WeatherApiService())),
        RepositoryProvider(create: (_) => ProfileRepository(localStorage)),
        RepositoryProvider(create: (_) => PostRepository(localStorage)),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthCubit(context.read<AuthRepository>())..checkAuth(),
          ),
          BlocProvider(
            create: (context) => WeatherCubit(context.read<WeatherRepository>()),
          ),
          BlocProvider(
            create: (context) => ProfileCubit(context.read<ProfileRepository>()),
          ),
          BlocProvider(
            create: (context) => PostCubit(context.read<PostRepository>()),
          ),
        ],
        child: MaterialApp(
          title: 'Weather Social',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(),
            ),
          ),
          home: const AuthGate(),
        ),
      ),
    );
  }
}

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state.status == AuthStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.status == AuthStatus.authenticated && state.user != null) {
          return MainShell(user: state.user!);
        }

        return const LoginScreen();
      },
    );
  }
}
